From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fast-cli-zig: init at 0.3.5
Date: Sat, 28 Feb 2026 16:20:44 +0000
Message-ID: <493300.rc2867614429@nixpkgs.nixlore.dev>
In-Reply-To: <493300.patch.c2c46e4dba17@nixpkgs.nixlore.dev>
References: <493300@nixpkgs.nixlore.dev> <493300.patch.c2c46e4dba17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493300#discussion_r2867614429
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fast-cli-zig/package.nix b/pkgs/by-name/fa/fast-cli-zig/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +          src
> +          pname
> +          version
> +          ;
> +        hash = "sha256-5Th+KSDjAJwR9dtNEDhmpGx/qIuG7SH/AaD3AYIRqvk=";
> +      }
> +    } $ZIG_GLOBAL_CACHE_DIR/p
> +  '';

I just found out that `nix-update` is not able to update this dependency hash. Am I doing this wrong, ie. is there a way where nix-update can work here?
