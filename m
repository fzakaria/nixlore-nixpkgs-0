From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protopedal: init at 2.5
Date: Mon, 11 Aug 2025 15:23:11 +0000
Message-ID: <432559.rc2267119580@nixpkgs.nixlore.dev>
In-Reply-To: <432559.rc2267063862@nixpkgs.nixlore.dev>
References: <432559@nixpkgs.nixlore.dev> <432559.rc2267063862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432559#discussion_r2267119580
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protopedal/package.nix b/pkgs/by-name/pr/protopedal/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    repo = "protopedal";
> +    tag = "release-${finalAttrs.version}";
> +    hash = "sha256-3I7tpvqEE6IcWkKlRyCTF6J3+okyHwjC9ddylcU6PlE=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D protopedal -t $out/bin/

not necessary, `install` defaults to 755 when not specified
