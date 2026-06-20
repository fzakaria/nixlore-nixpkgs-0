From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: 0.3.10 -> 0.4.1
Date: Sat, 20 Jun 2026 04:44:00 +0000
Message-ID: <532786.rc3445465373@nixpkgs.nixlore.dev>
In-Reply-To: <532786.patch.cfc716ecf780@nixpkgs.nixlore.dev>
References: <532786@nixpkgs.nixlore.dev> <532786.patch.cfc716ecf780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532786#discussion_r3445465373
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
> @@ -7,28 +7,30 @@
> [...]
>  
>    __structuredAttrs = true;
>  
>    nativeBuildInputs = [
>      gzip
>      makeBinaryWrapper
>      pkg-config
> +    python3 # required for agent

What agent? Why it's in nativeBuildInputs?
