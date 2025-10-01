From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unified-memory-framework: init at 1.0.3
Date: Wed, 01 Oct 2025 08:41:55 +0000
Message-ID: <447643.rc2393861680@nixpkgs.nixlore.dev>
In-Reply-To: <447643.patch.1346c490888b@nixpkgs.nixlore.dev>
References: <447643@nixpkgs.nixlore.dev> <447643.patch.1346c490888b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447643#discussion_r2393861680
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unified-memory-framework/package.nix b/pkgs/by-name/un/unified-memory-framework/package.nix
> @@ -0,0 +1,163 @@
> [...]
> +
> +    # Flaky
> +    "test_provider_file_memory_ipc"
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/oneapi-src/unified-memory-framework";
> +    changelog = "https://github.com/oneapi-src/unified-memory-framework/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/oneapi-src/unified-memory-framework/releases/tag/v${finalAttrs.version}";
```
