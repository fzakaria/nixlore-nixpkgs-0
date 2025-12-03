From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] httpraqt: migrate to by-name
Date: Wed, 03 Dec 2025 23:54:50 +0000
Message-ID: <467648.rc2586966465@nixpkgs.nixlore.dev>
In-Reply-To: <467648.patch.dd1b0219c8a9@nixpkgs.nixlore.dev>
References: <467648@nixpkgs.nixlore.dev> <467648.patch.dd1b0219c8a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467648#discussion_r2586966465
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/httraqt/package.nix b/pkgs/by-name/ht/httraqt/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    broken = stdenv.hostPlatform.isDarwin;
> +    description = "Easy-to-use offline browser / website mirroring utility - QT frontend";
> +    mainProgram = "httraqt";
> +    homepage = "https://httraqt.sourceforge.net";

The homepage URL uses HTTP instead of HTTPS. Consider using 'https://httraqt.sourceforge.net' for better security, or verify if HTTPS is available for this domain.
