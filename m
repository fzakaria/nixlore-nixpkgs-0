From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.aotriton: 0.11.1b -> 0.12b (fix rocm torch builds)
Date: Sun, 20 Sep 2026 00:51:20 +0000
Message-ID: <562330.rc4055456162@nixpkgs.nixlore.dev>
In-Reply-To: <562330.rc3991256651@nixpkgs.nixlore.dev>
References: <562330@nixpkgs.nixlore.dev> <562330.rc3991256651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562330#discussion_r4055456162
X-GitHub-Login: LunNova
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

kinda upsetting that amd keep creating diamond edges

can we link pythonPackages.aiter.src in postPatch instead or similar?
