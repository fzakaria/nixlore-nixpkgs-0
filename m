From: "BlueskyFR" <BlueskyFR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bsol-grub2-theme: init at 1.0
Date: Sun, 28 Dec 2025 13:40:00 +0000
Message-ID: <474472.rc2649709404@nixpkgs.nixlore.dev>
In-Reply-To: <474472.rc2649491056@nixpkgs.nixlore.dev>
References: <474472@nixpkgs.nixlore.dev> <474472.rc2649491056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474472#discussion_r2649709404
X-GitHub-Login: BlueskyFR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bsol-grub2-theme/package.nix b/pkgs/by-name/bs/bsol-grub2-theme/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    cp -r bsol/ $out/
> +  '';
> +
> +  # Allow auto-update using `nixpkgs-update` ran by the update bot
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "grub2 blue-screen-of-life theme";

Should be good now! I tried to keep it descriptive and informative.
