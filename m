From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixtamal: init at 0.1.1-beta
Date: Tue, 27 Jan 2026 09:24:27 +0000
Message-ID: <484301.rc2731057569@nixpkgs.nixlore.dev>
In-Reply-To: <484301.patch.1765226658fc@nixpkgs.nixlore.dev>
References: <484301@nixpkgs.nixlore.dev> <484301.patch.1765226658fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484301#discussion_r2731057569
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixtamal/package.nix b/pkgs/by-name/ni/nixtamal/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    python3Packages.pygments
> +  ];
> +
> +  buildInputs = [
> +    coreutils
> +    nix-prefetch-darcs
> +    nix-prefetch-git
> +    nix-prefetch-pijul

Are these tools that you link against? If these are tools being called at runtime, you should use makeWrapper to ensure that these are available in the PATH
