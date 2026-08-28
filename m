From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlp: modernize
Date: Fri, 28 Aug 2026 15:42:11 +0000
Message-ID: <557241.rc3881931723@nixpkgs.nixlore.dev>
In-Reply-To: <557241.patch.100bea1741c6@nixpkgs.nixlore.dev>
References: <557241@nixpkgs.nixlore.dev> <557241.patch.100bea1741c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557241#discussion_r3881931723
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tlp/default.nix b/pkgs/tools/misc/tlp/default.nix
> @@ -141,19 +141,22 @@ stdenv.mkDerivation rec {
> [...]
>      inherit tlp-pd;
>    };
>  
>    meta = {
>      description = "Advanced Power Management for Linux";
>      homepage = "https://linrunner.de/en/tlp/docs/tlp-linux-advanced-power-management.html";
> -    changelog = "https://github.com/linrunner/TLP/releases/tag/${version}";
> +    changelog = "https://github.com/linrunner/TLP/releases/tag/${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/linrunner/TLP/releases/tag/${finalAttrs.src.tag}";
```
