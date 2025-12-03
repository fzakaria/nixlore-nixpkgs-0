From: "joncorv" <joncorv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmrs-gui: init at 1.5.1
Date: Wed, 03 Dec 2025 05:15:18 +0000
Message-ID: <467311.rc2583648276@nixpkgs.nixlore.dev>
In-Reply-To: <467311.rc2583580141@nixpkgs.nixlore.dev>
References: <467311@nixpkgs.nixlore.dev> <467311.rc2583580141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467311#discussion_r2583648276
X-GitHub-Login: joncorv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmrs-gui/package.nix b/pkgs/by-name/nm/nmrs-gui/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Wayland-native frontend for NetworkManager";
> +    homepage = "https://github.com/cachebag/nmrs";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      cachebag

yep of course.
