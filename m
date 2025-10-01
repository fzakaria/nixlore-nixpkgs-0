From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unified-memory-framework: init at 1.0.3
Date: Wed, 01 Oct 2025 08:47:10 +0000
Message-ID: <447643.rc2393873933@nixpkgs.nixlore.dev>
In-Reply-To: <447643.rc2393861680@nixpkgs.nixlore.dev>
References: <447643@nixpkgs.nixlore.dev> <447643.rc2393861680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447643#discussion_r2393873933
X-GitHub-Login: kilyanni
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

oops ^^'
