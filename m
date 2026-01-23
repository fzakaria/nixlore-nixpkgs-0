From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiro-cli: init at 1.24.0
Date: Fri, 23 Jan 2026 22:58:52 +0000
Message-ID: <478587.rc2723126301@nixpkgs.nixlore.dev>
In-Reply-To: <478587.patch.9967e507b531@nixpkgs.nixlore.dev>
References: <478587@nixpkgs.nixlore.dev> <478587.patch.9967e507b531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478587#discussion_r2723126301
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiro-cli/package.nix b/pkgs/by-name/ki/kiro-cli/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
> +    autoPatchelfHook
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    undmg
> +  ];
> +

Could you add `strictDeps = true;` ?
