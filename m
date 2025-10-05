From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] music-assistant: build librespot fork
Date: Sun, 05 Oct 2025 17:47:50 +0000
Message-ID: <447147.rc2404590053@nixpkgs.nixlore.dev>
In-Reply-To: <447147.r3302477525@nixpkgs.nixlore.dev>
References: <447147@nixpkgs.nixlore.dev> <447147.r3302477525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447147#discussion_r2404590053
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/librespot-ma.nix b/pkgs/by-name/mu/music-assistant/librespot-ma.nix
> @@ -0,0 +1,38 @@
> [...]
> +    pkg-config
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [ openssl ];
> +
> +  meta = {
> +    description = "Music Assistant fork of librespot, an open source Spotify client library";

```suggestion
    description = "Fork of librespot for use in Music Assistant only";
```
