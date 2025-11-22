From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh,nh-unwrapped: split into two packages
Date: Sat, 22 Nov 2025 16:43:03 +0000
Message-ID: <463477.rc2553234664@nixpkgs.nixlore.dev>
In-Reply-To: <463477.patch.d3cc6458881f@nixpkgs.nixlore.dev>
References: <463477@nixpkgs.nixlore.dev> <463477.patch.d3cc6458881f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463477#discussion_r2553234664
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nh/nh-unwrapped/package.nix b/pkgs/by-name/nh/nh-unwrapped/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    hash = "sha256-6n5SVO8zsdVTD691lri7ZcO4zpqYFU8GIvjI6dbxkA8=";
> +  };
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +    makeBinaryWrapper

Unused?
