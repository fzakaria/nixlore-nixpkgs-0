From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimega: init at 3.0.1
Date: Mon, 27 Jul 2026 23:08:51 +0000
Message-ID: <544060.rc3661545278@nixpkgs.nixlore.dev>
In-Reply-To: <544060.rc3655507949@nixpkgs.nixlore.dev>
References: <544060@nixpkgs.nixlore.dev> <544060.rc3655507949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544060#discussion_r3661545278
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minimega/package.nix b/pkgs/by-name/mi/minimega/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +    # Copy out the assets for miniweb
> +    mkdir -p $out/share/web
> +    cp -r web/* $out/share/web
> +  '';
> +
> +  postFixup = ''
> +    # Wrap miniweb to pass the webroot

What is this comment? It is blank.
