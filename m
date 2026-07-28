From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-compute-runtime: fix binary name
Date: Tue, 28 Jul 2026 21:40:49 +0000
Message-ID: <546813.rc3669378302@nixpkgs.nixlore.dev>
In-Reply-To: <546813.patch.40d3ac003bf7@nixpkgs.nixlore.dev>
References: <546813@nixpkgs.nixlore.dev> <546813.patch.40d3ac003bf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546813#discussion_r3669378302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-compute-runtime/package.nix b/pkgs/by-name/in/intel-compute-runtime/package.nix
> @@ -42,6 +42,9 @@ stdenv.mkDerivation (finalAttrs: {
>      # disable spectre mitigations (already mitigated in the kernel)
>      # https://bugs.launchpad.net/ubuntu/+source/intel-compute-runtime/+bug/2110131
>      (lib.cmakeBool "NEO_DISABLE_MITIGATIONS" true)
> +    # needed for meta.mainProgram to match
> +    # identified in https://github.com/NixOS/nixpkgs/pull/541907#issuecomment-5106051194

```suggestion
    # install ocloc without a version suffix
```
