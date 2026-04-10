From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Fri, 10 Apr 2026 20:30:03 +0000
Message-ID: <506150.rc3066603194@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3062895956@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3062895956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3066603194
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +        };
> +        "x86_64-linux" = {
> +          mathworks_platform = "glnxa64";
> +          hash = "sha256-lsCa2xT0mXUGunNcs2PsE04ItOOybxlQhmNuKa/qs6M=";
> +        };
> +      };
> +    in
> +    stdenvNoCC.mkDerivation {

`finalAttrs` is the idiomatic way of recursively referring to attributes in Nixpkgs.
