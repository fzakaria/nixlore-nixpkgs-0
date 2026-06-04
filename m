From: "talal" <talal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] losange: init at 0.10.1
Date: Thu, 04 Jun 2026 22:51:01 +0000
Message-ID: <526191.rc3359336019@nixpkgs.nixlore.dev>
In-Reply-To: <526191.rc3359268891@nixpkgs.nixlore.dev>
References: <526191@nixpkgs.nixlore.dev> <526191.rc3359268891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526191#discussion_r3359336019
X-GitHub-Login: talal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losange/package.nix b/pkgs/by-name/lo/losange/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  # Losange will automatically download the required version of `server.js` at runtime.
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix PATH : "${lib.makeBinPath [ nodejs ]}"
> +    )
> +  '';
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };

Done!
