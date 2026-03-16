From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snmalloc: init at 0.7.4
Date: Mon, 16 Mar 2026 13:55:18 +0000
Message-ID: <500360.rc2940540455@nixpkgs.nixlore.dev>
In-Reply-To: <500360.patch.1b3b41288caf@nixpkgs.nixlore.dev>
References: <500360@nixpkgs.nixlore.dev> <500360.patch.1b3b41288caf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500360#discussion_r2940540455
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snmalloc/package.nix b/pkgs/by-name/sn/snmalloc/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +        * Deallocations occur in large batches
> +
> +      Both of these can cause massive reductions in performance of other allocators, but
> +      do not for snmalloc.
> +    '';
> +    homepage = "https://github.com/microsoft/snmalloc";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.unix;

They explicitly support Windows.
