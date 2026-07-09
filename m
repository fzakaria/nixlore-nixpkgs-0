From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.majutsu: init at 0.6.0-unstable-2026-07-09
Date: Thu, 09 Jul 2026 19:09:21 +0000
Message-ID: <540007.rc3554161669@nixpkgs.nixlore.dev>
In-Reply-To: <540007.rc3553638029@nixpkgs.nixlore.dev>
References: <540007@nixpkgs.nixlore.dev> <540007.rc3553638029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540007#discussion_r3554161669
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/majutsu/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/majutsu/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=main" ]; };
> +
> +  meta = {
> +    description = "Magit for jujutsu";
> +    homepage = "https://github.com/0WD0/majutsu";
> +    maintainers = with lib.maintainers; [ shunueda ];
> +    license = with lib.licenses; [

I am fine with `with` being used with a limited scope (e.g., toplevel `with` has a too large scope) in Nixpkgs.  (I avoid using `with` in my personal nix code though.)

So I think `maintainers` here is fine.

A LOT OF related discussion can be found in #292468.
