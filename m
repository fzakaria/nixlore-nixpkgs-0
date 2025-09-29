From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lis: init at 2.1.10
Date: Mon, 29 Sep 2025 20:57:41 +0000
Message-ID: <447222.rc2389257112@nixpkgs.nixlore.dev>
In-Reply-To: <447222.patch.80ed44292147@nixpkgs.nixlore.dev>
References: <447222@nixpkgs.nixlore.dev> <447222.patch.80ed44292147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447222#discussion_r2389257112
X-GitHub-Login: Sigmanificient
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

I see the derivation expose 14 binaries, is there a main one? In that case it would be better to have `mainProgram` set.
