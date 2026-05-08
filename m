From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.license: add JSON, vimPlugins.barbar-nvim: set license
Date: Fri, 08 May 2026 13:50:57 +0000
Message-ID: <518023.rc3209098391@nixpkgs.nixlore.dev>
In-Reply-To: <518023.rc3208243647@nixpkgs.nixlore.dev>
References: <518023@nixpkgs.nixlore.dev> <518023.rc3208243647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518023#discussion_r3209098391
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
> @@ -865,6 +865,12 @@ lib.mapAttrs mkLicense (
>        fullName = "ISC License";
>      };
>  
> +    json = {
> +      spdxId = "JSON";
> +      fullName = "JSON License";
> +      free = false;
> +    };

My bad thats indeed unfree.
