From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] changelogen: init at 0.6.2
Date: Sun, 05 Oct 2025 10:17:37 +0000
Message-ID: <448777.rc2404401212@nixpkgs.nixlore.dev>
In-Reply-To: <448777.patch.bff87305ed7f@nixpkgs.nixlore.dev>
References: <448777@nixpkgs.nixlore.dev> <448777.patch.bff87305ed7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448777#discussion_r2404401212
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/changelogen/package.nix b/pkgs/by-name/ch/changelogen/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  meta = {
> +    description = "Beautiful Changelogs using Conventional Commits";
> +    homepage = "https://github.com/unjs/changelogen";
> +    changelog = "https://github.com/unjs/changelogen/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ higherorderlogic ];
> +    mainProgram = "changelogen";
> +  };

better specify `meta.platforms`, cuz this one takes a while to build (and without it Hydra won't build it)
