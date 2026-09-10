From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex-security: init at 0.1.31
Date: Thu, 10 Sep 2026 22:50:21 +0000
Message-ID: <548525.rc3984188270@nixpkgs.nixlore.dev>
In-Reply-To: <548525.patch.73f75429dd63@nixpkgs.nixlore.dev>
References: <548525@nixpkgs.nixlore.dev> <548525.patch.73f75429dd63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548525#discussion_r3984188270
X-GitHub-Login: SuperSandro2000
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

```suggestion
    changelog = "https://github.com/openai/codex-security/releases/tag/${finalAttrs.src.tag}";
```
