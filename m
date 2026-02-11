From: "pdg137" <pdg137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] js8call: replace with js8call-improved
Date: Wed, 11 Feb 2026 16:04:00 +0000
Message-ID: <486609.rc2794118460@nixpkgs.nixlore.dev>
In-Reply-To: <486609.rc2794052712@nixpkgs.nixlore.dev>
References: <486609@nixpkgs.nixlore.dev> <486609.rc2794052712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486609#discussion_r2794118460
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/js8call/package.nix b/pkgs/by-name/js/js8call/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  ];
> +
> +  # The "install" target is apparently no longer supported so we have
> +  # to copy the built assets explicitly.
> +  # https://github.com/JS8Call-improved/JS8Call-improved/issues/115
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share/doc/js8call $out/share/icons/hicolor/128x128/apps $out/share/applications
> +    cp JS8Call $out/bin/

We discussed above and just completely renamed it to lowercase, matching the previous version.
