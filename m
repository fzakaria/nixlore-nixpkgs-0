From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.3.0 -> 2025.6.0
Date: Tue, 04 Nov 2025 21:39:24 +0000
Message-ID: <434721.rc2492118626@nixpkgs.nixlore.dev>
In-Reply-To: <434721.rc2490329021@nixpkgs.nixlore.dev>
References: <434721@nixpkgs.nixlore.dev> <434721.rc2490329021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434721#discussion_r2492118626
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -84,10 +118,10 @@ buildNpmPackage {
>      owner = "cryptpad";
>      repo = "cryptpad";
>      rev = version;
> -    hash = "sha256-NxkVMsfLzdzifdn+f0C6mBJGd1oLwcMTAIXv+gBG7rI=";
> +    hash = "sha256-R8Oonrnb1tqvl1zTkWv5Xv/f8bFtUljD6X/re72IvsU=";

The darwin build always failed afaik :(

Since this is unrelated from the upgrade (and @themadbit doesn't seem to have a lot of bandwidth to deal with more changes) I'd appreciate if we could merge this PR mostly as is and iterate; given the new errors I guess there are other such case collisions in deps so someone who has access to a darwin machine (and want to run cryptpad) could open a PR

(the onlyoffice_fetch improvement and s/rev/tag/ make sense though, I can't update the PR directly but happy to prepare a branch with these rolled in if that helps)
