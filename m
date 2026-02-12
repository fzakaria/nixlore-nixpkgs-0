From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nasctui: init at 1.0.4
Date: Thu, 12 Feb 2026 14:57:46 +0000
Message-ID: <489795.rc2799370973@nixpkgs.nixlore.dev>
In-Reply-To: <489795.rc2799163145@nixpkgs.nixlore.dev>
References: <489795@nixpkgs.nixlore.dev> <489795.rc2799163145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489795#discussion_r2799370973
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nasctui/package.nix b/pkgs/by-name/na/nasctui/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  meta = {
> +    description = "Do maths like a normal person - A terminal calculator";
> +    homepage = "https://github.com/parnoldx/nascTUI";
> +    license = lib.licenses.gpl2Only;
> +    maintainers = with lib.maintainers; [ matthewcroughan ];
> +    mainProgram = "nasc";
> +    platforms = lib.platforms.linux;

Nvm: Does not build on macOS, I was a bit naive here
https://github.com/Necoro/nixpkgs-review-gha/actions/runs/21951453018
