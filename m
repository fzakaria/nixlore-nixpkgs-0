From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nam-shub-of-enki: init at 0-unstable-2026-08-16
Date: Sun, 18 Oct 2026 12:25:49 +0000
Message-ID: <575149.rc4307004017@nixpkgs.nixlore.dev>
In-Reply-To: <575149.rc4304568009@nixpkgs.nixlore.dev>
References: <575149@nixpkgs.nixlore.dev> <575149.rc4304568009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575149#discussion_r4307004017
X-GitHub-Login: SigmaSquadron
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

A diffoscope shows no difference in the output when built with `git`, as opposed to the current derivation that omits `git`.
