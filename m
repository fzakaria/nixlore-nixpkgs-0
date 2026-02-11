From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gearmulator: init at 2.1.1
Date: Wed, 11 Feb 2026 18:35:06 +0000
Message-ID: <478311.rc2794844169@nixpkgs.nixlore.dev>
In-Reply-To: <478311.patch.fc68b03d7fd0@nixpkgs.nixlore.dev>
References: <478311@nixpkgs.nixlore.dev> <478311.patch.fc68b03d7fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478311#discussion_r2794844169
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gearmulator/package.nix b/pkgs/by-name/ge/gearmulator/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +    libXcomposite
> +    libXcursor
> +    libXinerama
> +    libXrandr
> +    libXtst
> +    libXdmcp
> +    libXext
> +    libXtst

```suggestion
    libx11
    libxcomposite
    libxcursor
    libxinerama
    libxrandr
    libxtst
    libxdmcp
    libxext
```
Note that `libXtst` was added twice
