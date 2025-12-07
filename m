From: "milomc123" <milomc123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] startup-disk: init at 0.1.5
Date: Sun, 07 Dec 2025 11:36:29 +0000
Message-ID: <468068.rc2596249818@nixpkgs.nixlore.dev>
In-Reply-To: <468068.rc2596190029@nixpkgs.nixlore.dev>
References: <468068@nixpkgs.nixlore.dev> <468068.rc2596190029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468068#discussion_r2596249818
X-GitHub-Login: milomc123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/startup-disk/package.nix b/pkgs/by-name/st/startup-disk/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    tag = "${version}";
> +    hash = "sha256-258whEX6hKqfrk2aII15tuFEuB7NQUCNLEmi3OCOWV4=";
> +    domain = "gitlab.gnome.org";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    glib.dev

Ah okay, thank you for the explanation! 

The program fails to build when glib is only specified in buildInputs, does it make sense to specify in both buildInputs and nativeBuildInputs?
