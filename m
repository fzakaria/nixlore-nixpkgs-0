From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.aotriton: 0.11.1b -> 0.12b (fix rocm torch builds)
Date: Fri, 11 Sep 2026 16:27:42 +0000
Message-ID: <562330.rc3991256651@nixpkgs.nixlore.dev>
In-Reply-To: <562330.patch.50b8a9f12151@nixpkgs.nixlore.dev>
References: <562330@nixpkgs.nixlore.dev> <562330.patch.50b8a9f12151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562330#discussion_r3991256651
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/aotriton/default.nix b/pkgs/development/rocm-modules/aotriton/default.nix
> @@ -37,13 +37,13 @@ let
> [...]
>      owner = "ROCm";
>      repo = "aotriton";
>      tag = finalAttrs.version;
> -    hash = "sha256-F7JjyS+6gMdCpOFLldTsNJdVzzVwd6lwW7+V8ZOZfig=";
> +    hash = "sha256-zH4hsUczFpaok3CXCjhgFt7kDmvfPRHUBf2kpUegeOc=";
>      leaveDotGit = true;
>      # fetch all submodules except unused triton submodule that is ~500MB
>      postFetch = ''

It's possible to replace this `postFetch` step entirely if desired.
