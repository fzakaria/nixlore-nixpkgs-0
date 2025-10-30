From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tyrolienne: init at 1.1.0
Date: Thu, 30 Oct 2025 23:27:19 +0000
Message-ID: <457107.rc2479783048@nixpkgs.nixlore.dev>
In-Reply-To: <457107.patch.85b07cbc5e7d@nixpkgs.nixlore.dev>
References: <457107@nixpkgs.nixlore.dev> <457107.patch.85b07cbc5e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457107#discussion_r2479783048
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/tyrolienne/package.nix b/pkgs/by-name/ty/tyrolienne/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +      terminal = false;
> +    })
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Simple tool to convert, upload, and embed videos to zipline";

```suggestion
    description = "Simple tool to convert, upload, and embed videos to Zipline";
```
