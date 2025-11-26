From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mew: init at 1.0-unstable-2025-06-20
Date: Wed, 26 Nov 2025 08:30:59 +0000
Message-ID: <463370.rc2563949152@nixpkgs.nixlore.dev>
In-Reply-To: <463370.patch.935631dc4dc6@nixpkgs.nixlore.dev>
References: <463370@nixpkgs.nixlore.dev> <463370.patch.935631dc4dc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463370#discussion_r2563949152
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mew/package.nix b/pkgs/by-name/me/mew/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    wayland-scanner
> +  ];
> +  makeFlags = [
> +    # The PREFIX var is hardcoded in the makefile.
> +    "PREFIX=$(out)"
> +  ];
> +  meta = with lib; {
> +    description = "mew is a efficient dynamic menu for Wayland, an effective port of dmenu to Wayland.";

```suggestion
    description = "Efficient dynamic menu for Wayland, an effective port of dmenu to Wayland";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
