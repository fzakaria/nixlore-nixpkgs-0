From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Wed, 27 May 2026 15:16:22 +0000
Message-ID: <498040.rc3311802250@nixpkgs.nixlore.dev>
In-Reply-To: <498040.rc3311482091@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev> <498040.rc3311482091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#discussion_r3311802250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-semantic-conventions-ai/default.nix b/pkgs/development/python-modules/opentelemetry-semantic-conventions-ai/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    opentelemetry-semantic-conventions
> +  ];
> +
> +  pythonImportsCheck = [ "opentelemetry.semconv_ai" ];
> +
> +  meta = {
> +    description = "Open-source observability for your GenAI or LLM application, based on OpenTelemetry";
> +    homepage = "https://github.com/traceloop/openllmetry";

That package should already be on staging and this commit will be dropped when it is rebased
