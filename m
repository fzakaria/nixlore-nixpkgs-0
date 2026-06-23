From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] katvan: init at 0.12.1
Date: Tue, 23 Jun 2026 15:19:10 +0000
Message-ID: <534314.rc3460861117@nixpkgs.nixlore.dev>
In-Reply-To: <534314.patch.ebe133d0c583@nixpkgs.nixlore.dev>
References: <534314@nixpkgs.nixlore.dev> <534314.patch.ebe133d0c583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534314#discussion_r3460861117
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/katvan/package.nix b/pkgs/by-name/ka/katvan/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  meta = {
> +    description = "A bare-bones editor for Typst files, with a bias for Right-to-Left editing";
> +    homepage = "https://github.com/IgKh/katvan";
> +    changelog = "https://github.com/IgKh/katvan/blob/${finalAttrs.src.rev}/CHANGELOG.md";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ doronbehar ];
> +    mainProgram = "katvan";
> +    platforms = lib.platforms.all;

Did you build it at least on macOS?
