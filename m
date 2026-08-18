From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.mirage-bootvar: init at 1.0.1
Date: Tue, 18 Aug 2026 12:51:52 +0000
Message-ID: <553889.rc3804192442@nixpkgs.nixlore.dev>
In-Reply-To: <553889.patch.3a106f647206@nixpkgs.nixlore.dev>
References: <553889@nixpkgs.nixlore.dev> <553889.patch.3a106f647206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553889#discussion_r3804192442
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -2375,6 +2373,8 @@ let
>          gd4o = throw "ocamlPackages.gd4o is not maintained, use ocamlPackages.gd instead";
>          hol_light = pkgs.hol_light; # Added 2026-06-02
>          lablgtk-extras = throw "lablgtk-extras has been removed as it depends on sourceview2, which has been removed from nixpkgs"; # Added 2026-08-11
> +        mirage-bootvar-unix = throw "ocamlPackages.mirage-bootvar-unix has been removed, superseded by ocamlPackages.mirage-bootvar"; # Added 2026-08-18
> +        mirage-bootvar-xen = throw "ocamlPackages.mirage-bootvar-xen has been removed, superseded by ocamlPackages.mirage-bootvar"; # Added 2026-08-18

How about aliasing these to `mirage-bootvar` instead?
