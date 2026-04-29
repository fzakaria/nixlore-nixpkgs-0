From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: update changelogs (trivial cases)
Date: Wed, 29 Apr 2026 01:00:17 +0000
Message-ID: <514568.rc3158070937@nixpkgs.nixlore.dev>
In-Reply-To: <514568.patch.bc3c8aeb4633@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev> <514568.patch.bc3c8aeb4633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568#discussion_r3158070937
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cuda_gdb.nix b/pkgs/development/cuda-modules/packages/cuda_gdb.nix
> @@ -66,6 +66,6 @@ buildRedist {
>        applications running on actual hardware.
>      '';
>      homepage = "https://docs.nvidia.com/cuda/cuda-gdb";
> -    changelog = "https://docs.nvidia.com/cuda/cuda-gdb#release-notes";
> +    changelog = "https://docs.nvidia.com/cuda/cuda-gdb/";

```suggestion
    changelog = "https://docs.nvidia.com/cuda/cuda-gdb/#release-notes";
```
