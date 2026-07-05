From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucx: add missing submodule
Date: Sun, 05 Jul 2026 19:20:08 +0000
Message-ID: <538738.rc3525493354@nixpkgs.nixlore.dev>
In-Reply-To: <538738.patch.65f2ae67cb9a@nixpkgs.nixlore.dev>
References: <538738@nixpkgs.nixlore.dev> <538738.patch.65f2ae67cb9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538738#discussion_r3525493354
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uc/ucx/package.nix b/pkgs/by-name/uc/ucx/package.nix
> @@ -48,9 +48,14 @@ stdenv.mkDerivation (finalAttrs: {
>      owner = "openucx";
>      repo = "ucx";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-jREdHE+DpT0OQ1pVEUgWnA9hTCP1IsGeATmDTT3YmcM=";
> +    fetchSubmodules = true;

```suggestion
    # ...
    fetchSubmodules = true;
```
Please add a comment giving some context.
