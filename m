From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isl_0_27: init at 0.27
Date: Wed, 10 Sep 2025 21:04:16 +0000
Message-ID: <440585.c3276548324@nixpkgs.nixlore.dev>
In-Reply-To: <440585@nixpkgs.nixlore.dev>
References: <440585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440585#issuecomment-3276548324
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Once 0_27 gets merges I would prefer to delete older versions.
> 
> Glad to see that. I guess the final goal is to keep only one isl derivation, and migrate 0.27.0.nix to pkgs/by-name?
> 
> How about the follow steps:
> 
> * 1st: init isl_0_27 reusing pkgs/development/libraries/isl/generic.nix.
> * 2nd: delete older isl_* and point isl -> isl_0_27.
> * 3rd: rewrite and migrate isl to pkgs/by-name.

Reused `generic.nix`.
