From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-hyprland: init at 1.3
Date: Fri, 01 May 2026 08:54:22 +0000
Message-ID: <515253.rc3172661069@nixpkgs.nixlore.dev>
In-Reply-To: <515253.patch.e5c239dbabb0@nixpkgs.nixlore.dev>
References: <515253@nixpkgs.nixlore.dev> <515253.patch.e5c239dbabb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515253#discussion_r3172661069
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-hyprland/package.nix b/pkgs/by-name/ca/catppuccin-hyprland/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    "macchiato"
> +  ];
> +in
> +lib.checkListOfEnum "Invalid flavour(s), valid flavours are ${toString validFlavours}" validFlavours
> +  catppuccinFlavours
> +  stdenvNoCC.mkDerivation
> +  {
> +    inherit pname version;

```suggestion
  (finalAttrs: {
    pname = "catppuccin-hyprland";
    version = "1.3";
```
