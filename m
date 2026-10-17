From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nam-shub-of-enki: init at 0-unstable-2026-08-16
Date: Sat, 17 Oct 2026 21:24:07 +0000
Message-ID: <575149.rc4304568009@nixpkgs.nixlore.dev>
In-Reply-To: <575149.patch.e2154dab0d98@nixpkgs.nixlore.dev>
References: <575149@nixpkgs.nixlore.dev> <575149.patch.e2154dab0d98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575149#discussion_r4304568009
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nam-shub-of-enki/package.nix b/pkgs/by-name/na/nam-shub-of-enki/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +        (with epkgs; [
> +          org-roam
> +          ox-hugo
> +          projectile
> +        ])
> +      );
> +    in
> +    [

Hmm, there's no `git` dependency here that exists in upstream packaging. We haven't found what it would be used for, so we're assuming it's just... not really used for anything, but just want to double-check that this is intentional.
