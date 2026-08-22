From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: cleanup and properly fix vscodium
Date: Sat, 22 Aug 2026 19:48:30 +0000
Message-ID: <549004.rc3836869020@nixpkgs.nixlore.dev>
In-Reply-To: <549004.patch.e992e70b8712@nixpkgs.nixlore.dev>
References: <549004@nixpkgs.nixlore.dev> <549004.patch.e992e70b8712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549004#discussion_r3836869020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isabelle/vscodium.nix b/pkgs/by-name/is/isabelle/vscodium.nix
> @@ -0,0 +1,49 @@
> [...]
> +  # instead it is executed through `isabelle vscode`, which calls electron with the proper arguments
> +  installExecutable = false;
> +  appDir = "vscodium";
> +
> +  dontFixup = stdenv.hostPlatform.isDarwin;
> +
> +  meta = {
> +    description = "A patched version of vscodium with support for Isabelle specific charsets";

```suggestion
    description = "Patched version of vscodium with support for Isabelle specific charsets";
```
