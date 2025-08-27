From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] font-adobe-{100dpi,75dpi,utopia-{100dpi,75dpi,type1}}: refactor, move to pkgs/by-name & rename from xorg namespace
Date: Wed, 27 Aug 2025 16:11:45 +0000
Message-ID: <437110.rc2304523792@nixpkgs.nixlore.dev>
In-Reply-To: <437110.patch.0861e46c26e2@nixpkgs.nixlore.dev>
References: <437110@nixpkgs.nixlore.dev> <437110.patch.0861e46c26e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437110#discussion_r2304523792
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -64,6 +64,11 @@ lib.mapAttrs mkLicense (
>        free = false;
>      };
>  
> +    adobeUtopia = {
> +      fullName = "Adobe Utopia Font License";
> +      spdxId = "Adobe-Utopia";
> +    };

`free = false;`? I don't see permission to modify.
