From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activitywatch: 0.13.2 -> 0.14.2
Date: Tue, 10 Nov 2026 21:38:22 +0000
Message-ID: <578526.rc4530851581@nixpkgs.nixlore.dev>
In-Reply-To: <578526.rc4430678446@nixpkgs.nixlore.dev>
References: <578526@nixpkgs.nixlore.dev> <578526.rc4430678446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578526#discussion_r4530851581
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/activitywatch/default.nix b/pkgs/applications/office/activitywatch/default.nix
> @@ -99,6 +113,10 @@ rec {
>        python3Packages.setuptools
>      ];
>  
> +    pythonRelaxDeps = [
> +      "aw-core"
> +    ];
> +

yep, dropped it now that aw-core 0.5.18 is in, builds fine without it
