From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mbedtls_2: drop
Date: Fri, 08 May 2026 15:20:48 +0000
Message-ID: <517426.rc3209619988@nixpkgs.nixlore.dev>
In-Reply-To: <517426.patch.b19da3c7a809@nixpkgs.nixlore.dev>
References: <517426@nixpkgs.nixlore.dev> <517426.patch.b19da3c7a809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517426#discussion_r3209619988
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1365,6 +1367,7 @@ mapAliases {
>    matrix-appservice-slack = throw "'matrix-appservice-slack' has been removed, as it relies on Classic Slack Apps, which no longer exist, and is abandoned upstream"; # Added 2025-11-11
>    matrix-synapse-tools.rust-synapse-compress-state = throw "'matrix-synapse-tools.rust-synapse-compress-state' has been renamed to/replaced by 'rust-synapse-compress-state'"; # Converted to throw 2025-10-27
>    matrix-synapse-tools.synadm = throw "'matrix-synapse-tools.synadm' has been renamed to/replaced by 'synadm'"; # Converted to throw 2025-10-27
> +  mbedtls_2 = throw "'mbedtls_2' has been removed as reached its end of life. Migrate to 'mbedtls'.";

```suggestion
  mbedtls_2 = throw "'mbedtls_2' has been removed as it reached its end of life. Migrate to 'mbedtls'.";
```
