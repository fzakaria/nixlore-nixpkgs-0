From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omacut: init at 0.8.4
Date: Fri, 13 Nov 2026 19:30:55 +0000
Message-ID: <587625.rc4567711247@nixpkgs.nixlore.dev>
In-Reply-To: <587625.patch.a70592691588@nixpkgs.nixlore.dev>
References: <587625@nixpkgs.nixlore.dev> <587625.patch.a70592691588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587625#discussion_r4567711247
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omacut/package.nix b/pkgs/by-name/om/omacut/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    owner = "omacom";
> +    repo = "omacut";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-g6xtaj6XSkP4B49H6McLQXV2pK9y0i2MwSF8R341mxw=";
> +  };
> +
> +  nativeBuildInputs = [
> +    qt6.qmake

No way they are using qmake in 2026, check again.
