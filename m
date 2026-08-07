From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mediaharbor: init at 2.1.0
Date: Fri, 07 Aug 2026 04:08:31 +0000
Message-ID: <550041.rc3733365417@nixpkgs.nixlore.dev>
In-Reply-To: <550041.patch.332fb9faf98e@nixpkgs.nixlore.dev>
References: <550041@nixpkgs.nixlore.dev> <550041.patch.332fb9faf98e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550041#discussion_r3733365417
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mediaharbor/package.nix b/pkgs/by-name/me/mediaharbor/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    glib.dev
> +    gtk3.dev
> +    harfbuzz.dev
> +    libsoup_3.dev
> +    pango.dev
> +    webkitgtk_4_1.dev
> +    zlib.dev
> +  ];

This is done for you. No need to specify the `dev` outputs either. Just place these packages in `buildInputs` and it should just work as long as `pkg-config` is in `nativeBuildInputs`.
