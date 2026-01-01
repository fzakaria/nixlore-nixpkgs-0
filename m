From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tlp-pd: init at 1.9.0
Date: Thu, 01 Jan 2026 15:13:35 +0000
Message-ID: <475894.rc2656422790@nixpkgs.nixlore.dev>
In-Reply-To: <475894.rc2656411756@nixpkgs.nixlore.dev>
References: <475894@nixpkgs.nixlore.dev> <475894.rc2656411756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475894#discussion_r2656422790
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlp-pd/package.nix b/pkgs/by-name/tl/tlp-pd/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  makeFlags = [ "DESTDIR=${placeholder "out"}" ];
> +
> +  installTargets = [
> +    "install-pd"
> +    "install-man-pd"
> +  ];
> +
> +  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ tlp ]}" ];

Oh if that's the only place we can patch that one instance?
