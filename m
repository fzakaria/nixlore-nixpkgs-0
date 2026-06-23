From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: 0.3.10 -> 0.4.1
Date: Tue, 23 Jun 2026 07:05:08 +0000
Message-ID: <532786.rc3457690276@nixpkgs.nixlore.dev>
In-Reply-To: <532786.rc3445465373@nixpkgs.nixlore.dev>
References: <532786@nixpkgs.nixlore.dev> <532786.rc3445465373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532786#discussion_r3457690276
X-GitHub-Login: dwt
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

See https://github.com/NixOS/nixpkgs/blob/a0c40cbc42543f714cce4539e1d040793b8109b4/pkgs/by-name/fe/fence/package.nix#L65-L72 for an example
