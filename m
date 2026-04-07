From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snmalloc: init at 0.7.4
Date: Tue, 07 Apr 2026 01:43:16 +0000
Message-ID: <500360.rc3042467935@nixpkgs.nixlore.dev>
In-Reply-To: <500360.patch.1b3b41288caf@nixpkgs.nixlore.dev>
References: <500360@nixpkgs.nixlore.dev> <500360.patch.1b3b41288caf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500360#discussion_r3042467935
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snmalloc/package.nix b/pkgs/by-name/sn/snmalloc/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    cmake
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Message passing based memory allocator";
> +    homepage = "https://github.com/microsoft/snmalloc";

```suggestion
    homepage = "https://github.com/microsoft/snmalloc";
    downloadPage = "https://github.com/microsoft/snmalloc/releases";
    changelog = "https://github.com/microsoft/snmalloc/releases/tag/${finalAttrs.src.tag}";
```
