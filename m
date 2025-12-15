From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Hatsune miku windows linux cursors
Date: Mon, 15 Dec 2025 04:02:56 +0000
Message-ID: <470876.rc2617865302@nixpkgs.nixlore.dev>
In-Reply-To: <470876.patch.8668bd5e7407@nixpkgs.nixlore.dev>
References: <470876@nixpkgs.nixlore.dev> <470876.patch.8668bd5e7407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470876#discussion_r2617865302
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hatsune-miku-windows-linux-cursors/package.nix b/pkgs/by-name/ha/hatsune-miku-windows-linux-cursors/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Hatsune Miku cursor theme.";
> +    homepage = "https://github.com/supermariofps/hatsune-miku-windows-linux-cursors";
> +    license = lib.licenses.unlicense;

Looking through the upstream repository I didn't found where they specify a license, and `unlicense` doesn't mean "without a license".
