From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Inventree: init pkgs, modules
Date: Mon, 16 Mar 2026 04:10:41 +0000
Message-ID: <478011.rc2938041734@nixpkgs.nixlore.dev>
In-Reply-To: <478011.patch.1d2048f5a87e@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev> <478011.patch.1d2048f5a87e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011#discussion_r2938041734
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-system-metrics/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-system-metrics/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  nativeCheckInputs = [
> +    opentelemetry-test-utils
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "opentelemetry.instrumentation.system_metrics" ];
> +
> +  meta = opentelemetry-instrumentation.meta // {

You should add yourself as maintainer.
