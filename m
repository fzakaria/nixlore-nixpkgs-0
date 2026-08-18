From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discordchatexporter-desktop: fix build for darwin + simpler
Date: Tue, 18 Aug 2026 14:23:02 +0000
Message-ID: <553777.rc3804949113@nixpkgs.nixlore.dev>
In-Reply-To: <553777.rc3804638527@nixpkgs.nixlore.dev>
References: <553777@nixpkgs.nixlore.dev> <553777.rc3804638527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553777#discussion_r3804949113
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discordchatexporter-desktop/package.nix b/pkgs/by-name/di/discordchatexporter-desktop/package.nix
> @@ -23,13 +37,68 @@ buildDotnetModule (finalAttrs: {
> [...]
> +        "Network"
> +        "Chat"
> +      ];
> +    })
> +  ];
> +
> +  passthru = {
> +    updateScript = gitUpdater { };

oh how interesting, never used an experimental-* before! 

but yeah.. you were right, all mended.
