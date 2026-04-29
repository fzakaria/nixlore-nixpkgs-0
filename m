From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: update changelogs (trivial cases)
Date: Wed, 29 Apr 2026 01:05:46 +0000
Message-ID: <514568.rc3158082582@nixpkgs.nixlore.dev>
In-Reply-To: <514568.r4193471878@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev> <514568.r4193471878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568#discussion_r3158082582
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fsspec-xrootd/default.nix b/pkgs/development/python-modules/fsspec-xrootd/default.nix
> @@ -60,7 +60,7 @@ buildPythonPackage (finalAttrs: {
>    meta = {
>      description = "XRootD implementation for fsspec";
>      homepage = "https://github.com/CoffeaTeam/fsspec-xrootd";
> -    changelog = "https://github.com/CoffeaTeam/fsspec-xrootd/releases/tag/${finalAttrs.src.tag}";
> +    changelog = "https://github.com/CoffeaTeam/fsspec-xrootd/releases/tag/v0.5.3";

this doesn't seem right
