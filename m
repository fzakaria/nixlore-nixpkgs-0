From: "asamonik" <asamonik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] creality-print: init at 7.2.1
Date: Mon, 17 Aug 2026 18:15:09 +0000
Message-ID: <553668.rc3797773711@nixpkgs.nixlore.dev>
In-Reply-To: <553668.rc3797717955@nixpkgs.nixlore.dev>
References: <553668@nixpkgs.nixlore.dev> <553668.rc3797717955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553668#discussion_r3797773711
X-GitHub-Login: asamonik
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

thanks, fixed. 
Tried initially to build it from source, but gave up at one point since barely anything was working + needed a lot of patches to the source. 
Also added the AI disclaimer
