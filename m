From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: rename fetchzip -> fetchArchive
Date: Mon, 15 Nov 2021 16:21:39 +0000
Message-ID: <142204.c969077347@nixpkgs.nixlore.dev>
In-Reply-To: <142204@nixpkgs.nixlore.dev>
References: <142204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142204#issuecomment-969077347
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sceptical that this is worth it. Sure, naming is suboptimal, but this is just gonna break backwards compatibility for a small benefit. The new `fetchzip` isn't even supposed to be used for all archives, since the whole situation in nixpkgs is relatively subtle and thus confusing, e. g. fetching an archive with `fetchurl` and relying on `unpackPhase`.
