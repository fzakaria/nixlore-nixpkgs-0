From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: update changelogs (trivial cases)
Date: Wed, 29 Apr 2026 01:00:32 +0000
Message-ID: <514568.rc3158071733@nixpkgs.nixlore.dev>
In-Reply-To: <514568.patch.28373b5b59d3@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev> <514568.patch.28373b5b59d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568#discussion_r3158071733
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cuda_nvprof.nix b/pkgs/development/cuda-modules/packages/cuda_nvprof.nix
> @@ -38,6 +38,6 @@ buildRedist {
>        profiling data is collected, and may also be saved for later viewing by either `nvprof` or the Visual Profiler.
>      '';
>      homepage = "https://docs.nvidia.com/cuda/profiler-users-guide#nvprof";
> -    changelog = "https://docs.nvidia.com/cuda/profiler-users-guide#changelog";
> +    changelog = "https://docs.nvidia.com/cuda/profiler-users-guide/";

```suggestion
    changelog = "https://docs.nvidia.com/cuda/profiler-users-guide/#changelog";
```
