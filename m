From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] creality-print: init at 7.2.1
Date: Mon, 17 Aug 2026 18:03:28 +0000
Message-ID: <553668.rc3797717955@nixpkgs.nixlore.dev>
In-Reply-To: <553668.r4953285496@nixpkgs.nixlore.dev>
References: <553668@nixpkgs.nixlore.dev> <553668.r4953285496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553668#discussion_r3797717955
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/creality-print/package.nix b/pkgs/by-name/cr/creality-print/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    maintainers = with lib.maintainers; [ asamonik ];
> +    mainProgram = pname;
> +    platforms = [ "x86_64-linux" ];
> +  };
> +}).overrideAttrs
> +  (_: {
> +    strictDeps = true;
> +  })

this is set by default in `wrapAppImage`
