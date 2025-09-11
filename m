From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radio-active: init at 2.9.1
Date: Thu, 11 Sep 2025 23:16:57 +0000
Message-ID: <441029.rc2342558665@nixpkgs.nixlore.dev>
In-Reply-To: <441029.patch.bb2ae01ef06e@nixpkgs.nixlore.dev>
References: <441029@nixpkgs.nixlore.dev> <441029.patch.bb2ae01ef06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441029#discussion_r2342558665
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radio-active/package.nix b/pkgs/by-name/ra/radio-active/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +      src = previousAttrs.src.override {
> +        inherit version;
> +        hash = "sha256-O30ExmvWu4spwDytFVPWGjR8w3XSTaWd2Z0LGQibq9g=";
> +      };
> +    }
> +  );
> +
> +  zenlog =

Is there any reason why this should not be under python3Packages?
