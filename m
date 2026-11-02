From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragon-media-backend: init at 0.90.1
Date: Mon, 02 Nov 2026 16:25:05 +0000
Message-ID: <582084.rc4444868325@nixpkgs.nixlore.dev>
In-Reply-To: <582084.patch.d75d531a18fe@nixpkgs.nixlore.dev>
References: <582084@nixpkgs.nixlore.dev> <582084.patch.d75d531a18fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582084#discussion_r4444868325
X-GitHub-Login: evanwporter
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

I think this will work but imo its more emblematic and succinct to use 

```
nix-update-script
```
