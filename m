From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gharial: init at 0.2.1
Date: Sun, 14 Jun 2026 11:05:01 +0000
Message-ID: <525676.rc3409430615@nixpkgs.nixlore.dev>
In-Reply-To: <525676.patch.03b7aacfcee1@nixpkgs.nixlore.dev>
References: <525676@nixpkgs.nixlore.dev> <525676.patch.03b7aacfcee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525676#discussion_r3409430615
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gharial/package.nix b/pkgs/by-name/gh/gharial/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  meta = {
> +    description = "Minimal external window manager for the river Wayland compositor";
> +    homepage = "https://github.com/gusahlg/gharial";
> +    license = with lib.licenses; [
> +      mit # or
> +      asl20
> +    ];

I think something like this works as well
```suggestion
    license = with lib.licenses; OR [
      mit
      asl20
    ];
```
Looking at https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix#L95-L98 I think this causes the search to show license as: A OR B, see https://search.nixos.org/packages?channel=26.05&query=vectorchord
