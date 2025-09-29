From: "carmelosca" <carmelosca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lis: init at 2.1.10
Date: Mon, 29 Sep 2025 21:56:35 +0000
Message-ID: <447222.rc2389359782@nixpkgs.nixlore.dev>
In-Reply-To: <447222.rc2389257112@nixpkgs.nixlore.dev>
References: <447222@nixpkgs.nixlore.dev> <447222.rc2389257112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447222#discussion_r2389359782
X-GitHub-Login: carmelosca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lis/package.nix b/pkgs/by-name/li/lis/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +      Lis (Library of Iterative Solvers for linear systems, pronounced [lis])
> +      is a parallel software library to solve discretized linear equations and
> +      eigenvalue problems that arise from the numerical solution of
> +      partial differential equations using iterative methods.
> +    '';
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ neural-blade ];
> +    platforms = platforms.unix;

There's no main program
