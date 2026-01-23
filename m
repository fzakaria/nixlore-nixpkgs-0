From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Fri, 23 Jan 2026 01:22:13 +0000
Message-ID: <470575.c3787672286@nixpkgs.nixlore.dev>
In-Reply-To: <470575@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#issuecomment-3787672286
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Had to remove the patch and optoins that came with the module due to the gh bot failing it because treefmt doesn't format `.diff`

Be aware that the formatter was [recently](https://github.com/NixOS/nixpkgs/pull/480141) updated on `master`. To get the same formatter locally, you'll need to fetch & rebase.

Once you have the up-to-date formatter, `nix-shell --run treefmt` should match the formatting used in CI.
