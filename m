From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gavl: init at 2.0.1
Date: Mon, 11 May 2026 04:58:53 +0000
Message-ID: <518832.rc3216439373@nixpkgs.nixlore.dev>
In-Reply-To: <518832.rc3216438405@nixpkgs.nixlore.dev>
References: <518832@nixpkgs.nixlore.dev> <518832.rc3216438405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518832#discussion_r3216439373
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gavl/package.nix b/pkgs/by-name/ga/gavl/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  ];
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  makeFlags = [ "LDFLAGS=-lm" ];
> +
> +  meta = with lib; {

Please avoid `with lib;` here instead just add `lib.` in front of what you need.
