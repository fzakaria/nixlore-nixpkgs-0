From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kirocrew: init at 0.11.2
Date: Sat, 29 Aug 2026 15:38:37 +0000
Message-ID: <553381.rc3886972046@nixpkgs.nixlore.dev>
In-Reply-To: <553381.patch.ca17ae732692@nixpkgs.nixlore.dev>
References: <553381@nixpkgs.nixlore.dev> <553381.patch.ca17ae732692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553381#discussion_r3886972046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kirocrew/package.nix b/pkgs/by-name/ki/kirocrew/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +      opentelemetry-api
> +      opentelemetry-sdk
> +      uv
> +    ]
> +    ++ qrcode.optional-dependencies.pil;
> +
> +  # Drop pysqlite3-binary requirement: nixpkgs doesn't package it, and stdlib sqlite3
> +  # works because FTS5 is enabled unconditionally.

```suggestion
  # We do not need pysqlite3-binary, because the stdlib sqlite3 works because FTS5 is enabled unconditionally.
```
