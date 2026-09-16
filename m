From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex-security: init at 0.1.31
Date: Wed, 16 Sep 2026 09:34:12 +0000
Message-ID: <548525.rc4024535749@nixpkgs.nixlore.dev>
In-Reply-To: <548525.rc3984188270@nixpkgs.nixlore.dev>
References: <548525@nixpkgs.nixlore.dev> <548525.rc3984188270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548525#discussion_r4024535749
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex-security/package.nix b/pkgs/by-name/co/codex-security/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +      "npm-v(.*)"
> +    ];
> +  };
> +
> +  meta = {
> +    description = "CLI and TypeScript SDK for finding, validating, and fixing security vulnerabilities in your code";
> +    homepage = "https://github.com/openai/codex-security";
> +    changelog = "https://github.com/openai/codex-security/releases/tag/npm-v${finalAttrs.version}";

Fixed in sheeeng@3ebb349782b001f3cea86a30e9e2198622285a1f.
