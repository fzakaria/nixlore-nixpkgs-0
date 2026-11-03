From: "Coca162" <Coca162@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragon-media-backend: init at 0.90.1
Date: Tue, 03 Nov 2026 01:59:27 +0000
Message-ID: <582084.rc4450085031@nixpkgs.nixlore.dev>
In-Reply-To: <582084.rc4444868325@nixpkgs.nixlore.dev>
References: <582084@nixpkgs.nixlore.dev> <582084.rc4444868325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582084#discussion_r4450085031
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragon-media-backend/package.nix b/pkgs/by-name/dr/dragon-media-backend/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    libpulseaudio
> +  ];
> +
> +  dontWrapQtApps = true;
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };

I'd personally prefer to avoid the full fledged tool if its simple enough not to, it feels a bit opaque to me.
