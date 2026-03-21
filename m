From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wpewebkit,webkitgtk_{6_0,4_1}: refactor to unified common.nix; add webkit WPE Port
Date: Sat, 21 Mar 2026 20:26:30 +0000
Message-ID: <501400.rc2970169912@nixpkgs.nixlore.dev>
In-Reply-To: <501400@nixpkgs.nixlore.dev>
References: <501400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501400#discussion_r2970169912
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkit/wpewebkit.nix b/pkgs/development/libraries/webkit/wpewebkit.nix
> @@ -0,0 +1,22 @@
> [...]
> +  callPackage,
> +  lib,
> +  clangStdenv,
> +  ...
> +}@args:
> +callPackage ./common.nix (
> +  {
> +    useGtkPort = false;

```suggestion
    port = "wpe";
```
