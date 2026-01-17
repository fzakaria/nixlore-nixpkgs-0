From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plezy: init at 1.14.1
Date: Sat, 17 Jan 2026 23:45:45 +0000
Message-ID: <480884.rc2701847671@nixpkgs.nixlore.dev>
In-Reply-To: <480884.patch.77a1e2962e7c@nixpkgs.nixlore.dev>
References: <480884@nixpkgs.nixlore.dev> <480884.patch.77a1e2962e7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480884#discussion_r2701847671
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plezy/package.nix b/pkgs/by-name/pl/plezy/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +    homepage = "https://github.com/edde746/plezy";
> +    mainProgram = "plezy";
> +    license = lib.licenses.gpl3;
> +    maintainers = [ ];
> +    platforms = lib.platforms.linux;
> +  };
> +
> +  passthru.updateScript = writeShellApplication {

By convention, this should be above `meta`
