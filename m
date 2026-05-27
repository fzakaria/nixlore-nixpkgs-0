From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Wed, 27 May 2026 16:25:55 +0000
Message-ID: <498040.rc3312260310@nixpkgs.nixlore.dev>
In-Reply-To: <498040.rc3311482395@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev> <498040.rc3311482395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#discussion_r3312260310
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-semantic-conventions-ai/default.nix b/pkgs/development/python-modules/opentelemetry-semantic-conventions-ai/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  dependencies = [
> +    opentelemetry-sdk
> +    opentelemetry-semantic-conventions
> +  ];
> +
> +  pythonImportsCheck = [ "opentelemetry.semconv_ai" ];
> +

Ignore opentelemetry changes in this PR, they are left because this PR was stacked on them, instead submit such changes to staging directly
