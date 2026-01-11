From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rye-lang: init at 0.0.96
Date: Sun, 11 Jan 2026 22:52:32 +0000
Message-ID: <479093.rc2680451954@nixpkgs.nixlore.dev>
In-Reply-To: <479093.patch.02950223e775@nixpkgs.nixlore.dev>
References: <479093@nixpkgs.nixlore.dev> <479093.patch.02950223e775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479093#discussion_r2680451954
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ry/rye-lang/package.nix b/pkgs/by-name/ry/rye-lang/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Rye is a high-level, dynamic programming language inspired by Rebol, Factor, Linux shells, and Go.";
> +    homepage = "https://github.com/refaktor/rye";
> +    license = lib.licenses.bsd3;
> +    mainProgram = "rye";
> +    maintainers = [ ];

Are you willing to maintain this package? Many packages in nixpkgs are not maintained, and adding new packages without a maintainer keep increasing the overall work
