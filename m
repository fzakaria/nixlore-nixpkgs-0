From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: herdr-desktop at 0.1.9
Date: Fri, 30 Oct 2026 12:45:31 +0000
Message-ID: <580925.rc4423742067@nixpkgs.nixlore.dev>
In-Reply-To: <580925.rc4423546597@nixpkgs.nixlore.dev>
References: <580925@nixpkgs.nixlore.dev> <580925.rc4423546597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580925#discussion_r4423742067
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/herdr-desktop/package.nix b/pkgs/by-name/he/herdr-desktop/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +      startupWMClass = "herdr-app";
> +    })
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 assets/icons/herdr-ui-icon-clean.svg \
> +      $out/share/icons/hicolor/scalable/apps/herdr-app.svg
> +    install -Dm644 LICENSE THIRD-PARTY-NOTICES -t $out/share/licenses/herdr-desktop

`meta.license` doesn't install the `LICENSE` file. I've kept them for now, but I can remove them if you want.
