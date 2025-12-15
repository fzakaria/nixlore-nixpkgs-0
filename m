From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-scheduler-hook: init at 0.4.0
Date: Mon, 15 Dec 2025 20:49:06 +0000
Message-ID: <471136.rc2620804427@nixpkgs.nixlore.dev>
In-Reply-To: <471136.rc2620792669@nixpkgs.nixlore.dev>
References: <471136@nixpkgs.nixlore.dev> <471136.rc2620792669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471136#discussion_r2620804427
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-scheduler-hook/package.nix b/pkgs/by-name/ni/nix-scheduler-hook/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  meta = {
> +    description = "Nix build hook that forwards remote builds to job schedulers.";
> +    homepage = "https://github.com/lisanna-dettwyler/nix-scheduler-hook";
> +    license = lib.licenses.lgpl21;
> +    mainProgram = "nsh";
> +    maintainers = with lib.maintainers; [ lisanna-dettwyler ];
> +    platforms = lib.platforms.all;

Good catch, thanks!
