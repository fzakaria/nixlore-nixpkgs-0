From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pi-coding-agent: build with bun
Date: Tue, 01 Sep 2026 18:30:26 +0000
Message-ID: <558575.rc3907134768@nixpkgs.nixlore.dev>
In-Reply-To: <558575.patch.c7f7cc588758@nixpkgs.nixlore.dev>
References: <558575@nixpkgs.nixlore.dev> <558575.patch.c7f7cc588758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558575#discussion_r3907134768
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
> @@ -114,6 +139,7 @@ buildNpmPackage (finalAttrs: {
>          fd
>        ]
>      } \
> +      --set PI_PACKAGE_DIR $out/share/pi \

Is this an unrelated change or does it have to do with the bun build?
