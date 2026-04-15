From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] depthai-core: init at 3.5.0
Date: Wed, 15 Apr 2026 17:47:07 +0000
Message-ID: <500215.rc3088366788@nixpkgs.nixlore.dev>
In-Reply-To: <500215.rc2938119873@nixpkgs.nixlore.dev>
References: <500215@nixpkgs.nixlore.dev> <500215.rc2938119873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500215#discussion_r3088366788
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-data/package.nix b/pkgs/by-name/de/depthai-data/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    homepage = "https://github.com/Amronos/depthai-data";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [
> +      amronos
> +    ];
> +  };
> +})

Perhaps something that could be done in a future PR? I just want to get things into a useable state rn.
