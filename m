From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.majutsu: init at 0.6.0-unstable-2026-07-09
Date: Thu, 09 Jul 2026 17:41:59 +0000
Message-ID: <540007.rc3553638029@nixpkgs.nixlore.dev>
In-Reply-To: <540007.patch.23cfb4e2f481@nixpkgs.nixlore.dev>
References: <540007@nixpkgs.nixlore.dev> <540007.patch.23cfb4e2f481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540007#discussion_r3553638029
X-GitHub-Login: panchoh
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

(non-blocking comment)

@jian-lin, what’s your take on the usage of `with lib.maintainers` and/or `with lib.licenses` vs.  full prefixes?
TIA!
