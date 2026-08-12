From: "Yonnix" <Yonnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photogimp: init at 3.1
Date: Wed, 12 Aug 2026 16:47:49 +0000
Message-ID: <551111.rc3768466603@nixpkgs.nixlore.dev>
In-Reply-To: <551111.rc3760421636@nixpkgs.nixlore.dev>
References: <551111@nixpkgs.nixlore.dev> <551111.rc3760421636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551111#discussion_r3768466603
X-GitHub-Login: Yonnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photogimp/package.nix b/pkgs/by-name/ph/photogimp/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +        "RasterGraphics"
> +      ];
> +    })
> +  ];
> +  meta = with lib; {
> +    description = "A patch for GIMP 3+ for Adobe Photoshop users";
> +    homepage = "https://github.com/Diolinux/PhotoGIMP";
> +    license = licenses.gpl3Plus;

you are right GPL3 is specified license used in the repo
