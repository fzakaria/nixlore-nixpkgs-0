From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vikunja-desktop: fix desktop file and actually install it
Date: Fri, 11 Sep 2026 21:22:54 +0000
Message-ID: <560054.rc3993500823@nixpkgs.nixlore.dev>
In-Reply-To: <560054.patch.fd2b9640f64f@nixpkgs.nixlore.dev>
References: <560054@nixpkgs.nixlore.dev> <560054.patch.fd2b9640f64f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560054#discussion_r3993500823
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vikunja-desktop/package.nix b/pkgs/by-name/vi/vikunja-desktop/package.nix
> @@ -124,18 +126,20 @@ stdenv.mkDerivation (finalAttrs: {
>    passthru.updateScript = nix-update-script { };
>  
>    # The desktop item properties should be kept in sync with data from upstream:

A lot of these differ from upstream due to the different packaging here, so the comment is arguably misleading.
