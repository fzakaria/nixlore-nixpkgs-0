From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/86] Make staging-next from cherry-picked last staging-next-26.05
Date: Fri, 26 Jun 2026 15:00:53 +0000
Message-ID: <534248.c4810752732@nixpkgs.nixlore.dev>
In-Reply-To: <534248@nixpkgs.nixlore.dev>
References: <534248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534248#issuecomment-4810752732
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- It was useful to reduce the amount of rebuilds.
- All this gets undone in the following `staging-next` iteration, i.e. `staging` state was unchanged by this.
- I guess it would be best to finish PR #520553 soon, so that the icu in nodejs doesn't flap back and forth.  (and having it newer on stable than on unstable over longer term would weird in itself)
