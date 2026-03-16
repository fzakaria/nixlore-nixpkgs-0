From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snmalloc: init at 0.7.4
Date: Mon, 16 Mar 2026 13:53:05 +0000
Message-ID: <500360.rc2940527972@nixpkgs.nixlore.dev>
In-Reply-To: <500360.patch.1b3b41288caf@nixpkgs.nixlore.dev>
References: <500360@nixpkgs.nixlore.dev> <500360.patch.1b3b41288caf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500360#discussion_r2940527972
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snmalloc/package.nix b/pkgs/by-name/sn/snmalloc/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +      scenarios that can be problematic for other allocators:
> +
> +        * Allocations on one thread are freed by a different thread
> +        * Deallocations occur in large batches
> +
> +      Both of these can cause massive reductions in performance of other allocators, but
> +      do not for snmalloc.
> +    '';

Imho this is too much. The regular single-line description is sufficient.
