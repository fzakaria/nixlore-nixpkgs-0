From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex-security: init at 0.1.31
Date: Thu, 10 Sep 2026 22:51:43 +0000
Message-ID: <548525.rc3984195722@nixpkgs.nixlore.dev>
In-Reply-To: <548525.patch.73f75429dd63@nixpkgs.nixlore.dev>
References: <548525@nixpkgs.nixlore.dev> <548525.patch.73f75429dd63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548525#discussion_r3984195722
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex-security/package.nix b/pkgs/by-name/co/codex-security/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +    owner = "openai";
> +    repo = "codex-security";
> +    tag = "npm-v${finalAttrs.version}";
> +    hash = "sha256-WAU/vRpo3k2fIW1xIWoS9ZxopXoV0T80+95m2X/NUDY=";
> +  };
> +
> +  # The npm package lives in the `sdk/typescript` subdirectory of the
> +  # repository, so root the whole build there.

```suggestion
```
