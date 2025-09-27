From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-workspace: apply patch to fix crash with media applet
Date: Sat, 27 Sep 2025 07:53:20 +0000
Message-ID: <446469.rc2383978256@nixpkgs.nixlore.dev>
In-Reply-To: <446469.rc2383609481@nixpkgs.nixlore.dev>
References: <446469@nixpkgs.nixlore.dev> <446469.rc2383609481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446469#discussion_r2383978256
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/plasma/plasma-workspace/default.nix b/pkgs/kde/plasma/plasma-workspace/default.nix
> @@ -33,6 +34,12 @@ mkKdeDerivation {
>        # @QtBinariesDir@ only appears in the *removed* lines of the diff
>        QtBinariesDir = null;
>      })
> +    # Fixes https://github.com/NixOS/nixpkgs/issues/442630, next upstream release should already contain this patch
> +    (fetchpatch2 {

I changed it to `fetchpatch` now.
