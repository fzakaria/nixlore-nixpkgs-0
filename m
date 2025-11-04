From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.3.0 -> 2025.6.0
Date: Tue, 04 Nov 2025 22:39:23 +0000
Message-ID: <434721.rc2492230738@nixpkgs.nixlore.dev>
In-Reply-To: <434721.rc2490329021@nixpkgs.nixlore.dev>
References: <434721@nixpkgs.nixlore.dev> <434721.rc2490329021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434721#discussion_r2492230738
X-GitHub-Login: eljamm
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

You're right, the update looks good already thanks to you and Mark's great efforts, and the darwin failure can indeed be addressed in a followup.

> (the onlyoffice_fetch improvement and s/rev/tag/ make sense though, I can't update the PR directly but happy to prepare a branch with these rolled in if that helps)

That's greatly appreciated. I'm not against merging this PR in its current state and adding the suggestions later, but let's give Mark a little bit of time to address them, first.
