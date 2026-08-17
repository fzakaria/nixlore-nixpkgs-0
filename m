From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kirocrew: init at 0.11.2
Date: Mon, 17 Aug 2026 18:37:39 +0000
Message-ID: <553381.rc3797884349@nixpkgs.nixlore.dev>
In-Reply-To: <553381.patch.ca17ae732692@nixpkgs.nixlore.dev>
References: <553381@nixpkgs.nixlore.dev> <553381.patch.ca17ae732692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553381#discussion_r3797884349
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kirocrew/package.nix b/pkgs/by-name/ki/kirocrew/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +    qrcode
> +    pillow # Required by qrcode[pil]
> +    requests
> +    pyyaml
> +    opentelemetry-api
> +    opentelemetry-sdk
> +    uv
> +  ];

```suggestion
    requests
    pyyaml
    opentelemetry-api
    opentelemetry-sdk
    uv
  ]
  ++ qrcode.optional-dependency.pil;
```
If that does not exist, please add it.
