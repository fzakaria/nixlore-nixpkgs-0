From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea-cli: init at 2.0.0
Date: Fri, 20 Nov 2026 16:43:04 +0000
Message-ID: <586962.rc4645107479@nixpkgs.nixlore.dev>
In-Reply-To: <586962.patch.87ac0e7e4d98@nixpkgs.nixlore.dev>
References: <586962@nixpkgs.nixlore.dev> <586962.patch.87ac0e7e4d98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586962#discussion_r4645107479
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitea-cli/package.nix b/pkgs/by-name/gi/gitea-cli/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Gitea official CLI client";
> +    homepage = "https://gitea.com/gitea/cli";
> +    changelog = "https://gitea.com/gitea/cli/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ josh ];

Happy to be a co-maintainer of this:)
