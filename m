From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redlib: Make into modular service
Date: Wed, 31 Dec 2025 10:38:59 +0000
Message-ID: <475372.rc2655188053@nixpkgs.nixlore.dev>
In-Reply-To: <475372.patch.b45307bdcf55@nixpkgs.nixlore.dev>
References: <475372@nixpkgs.nixlore.dev> <475372.patch.b45307bdcf55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475372#discussion_r2655188053
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redlib/service.nix b/pkgs/by-name/re/redlib/service.nix
> @@ -0,0 +1,144 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = {
> +    process.argv = [
> +      ""
> +      "${lib.getExe cfg.package} ${args}"

This looks wrong.
