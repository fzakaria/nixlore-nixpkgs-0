From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opentelemetry-instrumentation-aio-pika: init at 0.64b0
Date: Mon, 21 Sep 2026 20:32:09 +0000
Message-ID: <558061.rc4066171796@nixpkgs.nixlore.dev>
In-Reply-To: <558061.patch.e1c6e1ec4cff@nixpkgs.nixlore.dev>
References: <558061@nixpkgs.nixlore.dev> <558061.patch.e1c6e1ec4cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558061#discussion_r4066171796
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-aio-pika/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-aio-pika/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  # tests
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage {
> +  inherit (opentelemetry-instrumentation) version src;
> +  pname = "opentelemetry-instrumentation-aio-pika";
> +  pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
