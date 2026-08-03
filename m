From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dispatcharr: init at 0.28.2
Date: Mon, 03 Aug 2026 11:09:19 +0000
Message-ID: <548530.rc3703368476@nixpkgs.nixlore.dev>
In-Reply-To: <548530.rc3700559012@nixpkgs.nixlore.dev>
References: <548530@nixpkgs.nixlore.dev> <548530.rc3700559012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548530#discussion_r3703368476
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dispatcharr/package.nix b/pkgs/by-name/di/dispatcharr/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +    description = "IPTV stream, M3U/EPG, and HDHomeRun management companion";
> +    homepage = "https://github.com/Dispatcharr/Dispatcharr";
> +    changelog = "https://github.com/Dispatcharr/Dispatcharr/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [
> +      staticdev
> +    ];
> +    mainProgram = "dispatcharr-manage";

Removed meta.mainProgram.
