From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelfmark: init at 1.2.0, add NixOS module and test
Date: Mon, 30 Mar 2026 02:00:01 +0000
Message-ID: <498942.rc3007170833@nixpkgs.nixlore.dev>
In-Reply-To: <498942.rc3007149284@nixpkgs.nixlore.dev>
References: <498942@nixpkgs.nixlore.dev> <498942.rc3007149284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498942#discussion_r3007170833
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shelfmark/package.nix b/pkgs/by-name/sh/shelfmark/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +      mkdir -p $out/share $out/bin
> +
> +      cp -r shelfmark $out/share/shelfmark
> +      cp -r data $out/share/data
> +      ln -s ${finalAttrs.passthru.frontend} $out/share/frontend-dist
> +
> +      makeWrapper ${gunicornScript} $out/bin/shelfmark \

Okay, I've moved the whole script inline.
