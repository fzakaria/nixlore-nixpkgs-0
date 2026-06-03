From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whichllm: init at 0.5.7
Date: Wed, 03 Jun 2026 21:53:16 +0000
Message-ID: <522384.rc3352157347@nixpkgs.nixlore.dev>
In-Reply-To: <522384.patch.68be53ef08b8@nixpkgs.nixlore.dev>
References: <522384@nixpkgs.nixlore.dev> <522384.patch.68be53ef08b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522384#discussion_r3352157347
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whichllm/package.nix b/pkgs/by-name/wh/whichllm/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  ];
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  pythonImportsCheck = [ "whichllm" ];
> +
> +  meta = {
> +    description = "Find the local LLM that actually runs and performs best on your hardware. Ranked by real, recency-aware benchmarks, not parameter count. One command, run it instantly";

```suggestion
    description = "Find the local LLM that actually runs and performs best on your hardware";
```
You can say more in `longDescription`.
