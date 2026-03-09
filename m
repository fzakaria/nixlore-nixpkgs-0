From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl-lsp: init at 0.6.0
Date: Mon, 09 Mar 2026 07:37:18 +0000
Message-ID: <497181.rc2903694832@nixpkgs.nixlore.dev>
In-Reply-To: <497181.rc2900052616@nixpkgs.nixlore.dev>
References: <497181@nixpkgs.nixlore.dev> <497181.rc2900052616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497181#discussion_r2903694832
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl-lsp/package.nix b/pkgs/by-name/pk/pkl-lsp/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ ryota2357 ];
> +    mainProgram = "pkl-lsp";
> +    platforms = lib.platforms.all;
> +    sourceProvenance = with lib.sourceTypes; [
> +      fromSource
> +      binaryBytecode # mitm cache
> +    ];

done
