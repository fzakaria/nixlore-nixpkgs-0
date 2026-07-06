From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs.pkgs.ghostel: add maintainer
Date: Mon, 06 Jul 2026 04:34:28 +0000
Message-ID: <538747.rc3526428510@nixpkgs.nixlore.dev>
In-Reply-To: <538747.patch.25b073030953@nixpkgs.nixlore.dev>
References: <538747@nixpkgs.nixlore.dev> <538747.patch.25b073030953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538747#discussion_r3526428510
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
> @@ -77,7 +77,10 @@ melpaBuild {
>    meta = {
>      homepage = "https://github.com/dakra/ghostel";
>      description = "Terminal emulator powered by libghostty";
> -    maintainers = with lib.maintainers; [ vonfry ];
> +    maintainers = with lib.maintainers; [
> +      vonfry
> +      rohan-datar

Not a blocker, but I’d suggest sorting the list lexicographically.
