From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: init at 3.7.5
Date: Fri, 12 Dec 2025 19:55:17 +0000
Message-ID: <470084.rc2615407802@nixpkgs.nixlore.dev>
In-Reply-To: <470084.patch.91aa5543661e@nixpkgs.nixlore.dev>
References: <470084@nixpkgs.nixlore.dev> <470084.patch.91aa5543661e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470084#discussion_r2615407802
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-shell/package.nix b/pkgs/by-name/no/noctalia-shell/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +      noctalia-shell-${version}/Commons \
> +      noctalia-shell-${version}/CREDITS.md \
> +      noctalia-shell-${version}/Helpers \
> +      noctalia-shell-${version}/Modules \
> +      noctalia-shell-${version}/Services \
> +      noctalia-shell-${version}/Shaders \
> +      noctalia-shell-${version}/Widgets \
> +      noctalia-shell-${version}/shell.qml

Do all of these need to be included? I think we should exclude everything that isn't strictly necessary (or even better, extract to temporary dir and only copy over needed things).
