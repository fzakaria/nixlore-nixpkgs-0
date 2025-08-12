From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gamdl: init at 3.8.4
Date: Tue, 12 Aug 2025 03:42:22 +0000
Message-ID: <432872.rc2268502735@nixpkgs.nixlore.dev>
In-Reply-To: <432872.patch.9c63d3e05291@nixpkgs.nixlore.dev>
References: <432872@nixpkgs.nixlore.dev> <432872.patch.9c63d3e05291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432872#discussion_r2268502735
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gamdl/package.nix b/pkgs/by-name/ga/gamdl/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +    m3u8
> +    mutagen
> +    pillow
> +    pywidevine
> +    yt-dlp
> +    requests
> +    pyyaml
> +  ];

```suggestion
  build-system = with python3Packages; [ flit-core ];

  dependencies = with python3Packages; [
    click
    colorama
    inquirerpy
    m3u8
    mutagen
    pillow
    pywidevine
    yt-dlp
    requests
    pyyaml
  ];
```
