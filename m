From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sm64ap: init at 0-unstable-2026-07-27
Date: Fri, 28 Aug 2026 21:29:08 +0000
Message-ID: <556081.rc3884170340@nixpkgs.nixlore.dev>
In-Reply-To: <556081.rc3883459971@nixpkgs.nixlore.dev>
References: <556081@nixpkgs.nixlore.dev> <556081.rc3883459971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556081#discussion_r3884170340
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/sm64ap/package.nix b/pkgs/by-name/sm/sm64ap/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +    longDescription = ''
> +      Note that you must supply a baserom yourself to extract assets from.
> +      If you are not using an US baserom, you must overwrite the "region" attribute with either "eu" or "jp".
> +    '';
> +    mainProgram = "sm64ex";
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [
> +      qubitnano

@MysaaJava please remove me from maintainers, I will probably revisit these archipelago mods in the future.
