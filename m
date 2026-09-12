From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vikunja-desktop: fix desktop file and actually install it
Date: Sat, 12 Sep 2026 15:51:34 +0000
Message-ID: <560054.rc3996735298@nixpkgs.nixlore.dev>
In-Reply-To: <560054.rc3993500823@nixpkgs.nixlore.dev>
References: <560054@nixpkgs.nixlore.dev> <560054.rc3993500823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560054#discussion_r3996735298
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vikunja-desktop/package.nix b/pkgs/by-name/vi/vikunja-desktop/package.nix
> @@ -124,18 +126,20 @@ stdenv.mkDerivation (finalAttrs: {
>    passthru.updateScript = nix-update-script { };
>  
>    # The desktop item properties should be kept in sync with data from upstream:

I agree, upstream partially even ships invalid desktop files (e.g. the one I've mentioned above uses the invalid category `Productivity`). I've removed the comment.
