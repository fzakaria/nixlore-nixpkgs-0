From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorry: init at 3.1.1
Date: Sat, 15 Aug 2026 22:00:00 +0000
Message-ID: <528585.rc3790354044@nixpkgs.nixlore.dev>
In-Reply-To: <528585.rc3790265760@nixpkgs.nixlore.dev>
References: <528585@nixpkgs.nixlore.dev> <528585.rc3790265760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528585#discussion_r3790354044
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lorry/package.nix b/pkgs/by-name/lo/lorry/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    ];
> +  };
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    changelog = "https://gitlab.com/CodethinkLabs/lorry/lorry2/-/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    description = "High performance software asset mirroring system.";

Oops, that was probably a rollback when I was syncing between devices. Fixed that line now.
