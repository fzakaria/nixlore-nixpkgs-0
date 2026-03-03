From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedoom: init at 0.13.0
Date: Tue, 03 Mar 2026 01:41:44 +0000
Message-ID: <494611.rc2875586548@nixpkgs.nixlore.dev>
In-Reply-To: <494611.rc2874636397@nixpkgs.nixlore.dev>
References: <494611@nixpkgs.nixlore.dev> <494611.rc2874636397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494611#discussion_r2875586548
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedoom/package.nix b/pkgs/by-name/fr/freedoom/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [
> +    asciidoc
> +    asciidoctor
> +    deutex
> +    python3Packages.pillow

Because we want a python environment with the pillow package in it, not just the pillow package.
