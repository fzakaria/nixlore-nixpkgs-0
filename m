From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhhyou-plugins: init at 0.67.0
Date: Tue, 28 Oct 2025 12:26:00 +0000
Message-ID: <456155.rc2469393040@nixpkgs.nixlore.dev>
In-Reply-To: <456155.rc2469060179@nixpkgs.nixlore.dev>
References: <456155@nixpkgs.nixlore.dev> <456155.rc2469060179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456155#discussion_r2469393040
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uh/uhhyou-plugins/package.nix b/pkgs/by-name/uh/uhhyou-plugins/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    libXcursor
> +    pango
> +    gtkmm3
> +    sqlite
> +  ];
> +
> +  postPatch = ''
> +    patch -p1 -d lib/vst3sdk/vstgui4/ < ${./cairographicscontext.patch}

> Would it be ok, if, instead, I do:

First of all, the comment is excellent. 2ndly. if the patch is already available in the source, why not apply it from there ? :smile: Instead of vendoring it or fetching it with another hash to maintain etc.
