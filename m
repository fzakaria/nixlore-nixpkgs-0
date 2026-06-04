From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlyre: init at 0.9.0
Date: Thu, 04 Jun 2026 08:30:18 +0000
Message-ID: <527886.rc3354591402@nixpkgs.nixlore.dev>
In-Reply-To: <527886.patch.116e5bbb44f5@nixpkgs.nixlore.dev>
References: <527886@nixpkgs.nixlore.dev> <527886.patch.116e5bbb44f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527886#discussion_r3354591402
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/texlyre/package.nix b/pkgs/by-name/te/texlyre/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  meta = {
> +    changelog = "https://github.com/TeXlyre/texlyre/releases/tag/${finalAttrs.src.rev}";
> +    description = "A local-first LaTeX & Typst web editor with real-time collaboration & offline support";
> +    homepage = "https://github.com/TeXlyre/texlyre";
> +    license = lib.licenses.agpl3Only;
> +    platforms = lib.platforms.linux;
> +    mainProgram = "texlyre";
> +    teams = with lib.maintainers; [ ngi ];

this should be `lib.teams` instead of `lib.maintainers`
