From: "quotejericho" <quotejericho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] mignon-icon-theme: init at 2025-09-05
Date: Fri, 12 Sep 2025 22:19:05 +0000
Message-ID: <442488.rc2345527096@nixpkgs.nixlore.dev>
In-Reply-To: <442488.rc2345513359@nixpkgs.nixlore.dev>
References: <442488@nixpkgs.nixlore.dev> <442488.rc2345513359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442488#discussion_r2345527096
X-GitHub-Login: quotejericho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mignon-icon-theme/package.nix b/pkgs/by-name/mi/mignon-icon-theme/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  dontDropIconThemeCache = true;
> +
> +  meta = with lib; {
> +    description = "Flat, Pastel, Cute Icons for Linux";
> +    homepage = "https://github.com/IgorFerreiraMoraes/Mignon-icon-theme";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with maintainers; [ Silk-OT ];
> +    mainProgram = "mignon-icon-theme";

Could you please elaborate? there is not executable besides an install.sh but that's not used with it ported into the installPhase.
