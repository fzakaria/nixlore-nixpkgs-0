From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keychron-udev-rules: init at 23-10-2025
Date: Thu, 23 Oct 2025 05:49:22 +0000
Message-ID: <454769.rc2453986862@nixpkgs.nixlore.dev>
In-Reply-To: <454769.rc2453978229@nixpkgs.nixlore.dev>
References: <454769@nixpkgs.nixlore.dev> <454769.rc2453978229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454769#discussion_r2453986862
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keychron-udev-rules/package.nix b/pkgs/by-name/ke/keychron-udev-rules/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  dontBuild = true;
> +  dontFixup = true;
> +
> +  installPhase = ''
> +    install -Dm644 $src $out/lib/udev/rules.d/60-keychron.rules
> +  '';
> +
> +  meta = with lib; {

This hasn't been fixed, but I guess it is not a big deal since an automated method has been setup and will be available soon to fix them all.
