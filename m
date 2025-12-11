From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmotor: init at 0.6.1
Date: Thu, 11 Dec 2025 23:09:51 +0000
Message-ID: <469999.rc2612351821@nixpkgs.nixlore.dev>
In-Reply-To: <469999.patch.13ccc4e03208@nixpkgs.nixlore.dev>
References: <469999@nixpkgs.nixlore.dev> <469999.patch.13ccc4e03208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469999#discussion_r2612351821
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmotor/package.nix b/pkgs/by-name/op/openmotor/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +    # Ensure views directory has __init__.py
> +    touch uilib/views/__init__.py
> +  '';
> +
> +  dontWrapQtApps = true;
> +  preFixup = ''
> +    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
> +  '';

are these contradictory?
