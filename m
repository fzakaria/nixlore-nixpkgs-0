From: "cguentherTUChemnitz" <cguentherTUChemnitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vllm: 0.16.0 -> 0.18.1
Date: Wed, 01 Apr 2026 08:47:55 +0000
Message-ID: <504975.rc3020686684@nixpkgs.nixlore.dev>
In-Reply-To: <504975.patch.473d1b66c467@nixpkgs.nixlore.dev>
References: <504975@nixpkgs.nixlore.dev> <504975.patch.473d1b66c467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504975#discussion_r3020686684
X-GitHub-Login: cguentherTUChemnitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -335,14 +335,14 @@ in
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "vllm-project";
>      repo = "vllm";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-7E67xVRlKmm+Hbp5nphhwH8SQC9LpCFNBfF2ZAOt79k=";
> +    hash = "sha256-X9bvzKar0NCdAHOQuQvHCCyFwU5VIMhWpBsI6P2DDIc=";

```suggestion
    hash = "sha256-oFlvsBqyskI30ZeTQRs2UiDCqejDSbU8PnBEG0LF+vw=";
```
