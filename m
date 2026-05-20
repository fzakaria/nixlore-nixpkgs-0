From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fittrackee: 0.11.2 -> 1.3.3
Date: Wed, 20 May 2026 14:10:51 +0000
Message-ID: <444673.c4499252267@nixpkgs.nixlore.dev>
In-Reply-To: <444673@nixpkgs.nixlore.dev>
References: <444673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444673#issuecomment-4499252267
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My error log:
> 

@traxys This happened to me once but a rebuild fixed it, so I thought it was a failure to fetch the source from codeberg or something. I'm able to repro on a wholly new machine. I've set the `sourceRoot` in the npmdeps now and that caused my re-re-rebuild to work so when you have capacity a rebuild would be appreciated.
