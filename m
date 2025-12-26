From: "claymorwan" <claymorwan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neuwaita-icon-theme: init at unstable-2025-12-04
Date: Fri, 26 Dec 2025 12:02:31 +0000
Message-ID: <474120.rc2648100874@nixpkgs.nixlore.dev>
In-Reply-To: <474120.rc2647916799@nixpkgs.nixlore.dev>
References: <474120@nixpkgs.nixlore.dev> <474120.rc2647916799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474120#discussion_r2648100874
X-GitHub-Login: claymorwan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neuwaita-icon-theme/package.nix b/pkgs/by-name/ne/neuwaita-icon-theme/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = {
> +    description = "A different take on adwaita theme.";

Is that really necessary ? Cuz what I put was the description from the repo
