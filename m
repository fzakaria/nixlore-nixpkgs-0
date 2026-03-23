From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drift: init at 0.6.1
Date: Mon, 23 Mar 2026 14:59:09 +0000
Message-ID: <501529.rc2975612436@nixpkgs.nixlore.dev>
In-Reply-To: <501529.patch.19332d1728a8@nixpkgs.nixlore.dev>
References: <501529@nixpkgs.nixlore.dev> <501529.patch.19332d1728a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501529#discussion_r2975612436
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drift/package.nix b/pkgs/by-name/dr/drift/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +      Every OS has a screensaver.  The terminal had nothing — until
> +      now.
> +    '';
> +    homepage = "https://github.com/phlx0/drift";
> +    changelog = "https://github.com/phlx0/drift/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ yiyu ];

Can you also add me as maintainer ? wanted to add the package but I saw your PR.
