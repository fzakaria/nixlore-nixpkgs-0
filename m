From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-user-dirs: 0.18 -> 0.19
Date: Sun, 04 Jan 2026 20:08:06 +0000
Message-ID: <476704.rc2659897693@nixpkgs.nixlore.dev>
In-Reply-To: <476704.rc2659853976@nixpkgs.nixlore.dev>
References: <476704@nixpkgs.nixlore.dev> <476704.rc2659853976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476704#discussion_r2659897693
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-user-dirs/package.nix b/pkgs/by-name/xd/xdg-user-dirs/package.nix
> @@ -1,49 +1,51 @@
> [...]
> +    meson
> +    ninja
> +    makeBinaryWrapper
>      libxslt
>      docbook_xsl
>      docbook_xml_dtd_43
> -  ]
> -  ++ lib.optionals stdenv.hostPlatform.isDarwin [ gettext ];

Fair enough, thanks for explaining, I haven't looked in the PR description. My bad.
