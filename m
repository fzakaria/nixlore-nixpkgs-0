From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gpu-screen-recorder: add overlayUI option with UI package
Date: Sat, 15 Aug 2026 21:39:07 +0000
Message-ID: <519117.rc3790320169@nixpkgs.nixlore.dev>
In-Reply-To: <519117.patch.437771eb5962@nixpkgs.nixlore.dev>
References: <519117@nixpkgs.nixlore.dev> <519117.patch.437771eb5962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519117#discussion_r3790320169
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  mesonBuildType = "release";
> +
> +  mesonFlags = [
> +    # should be handled in the nixos module

```suggestion
    # must be handled in the nixos module as extra file permissions are stripped in the nix store
```
