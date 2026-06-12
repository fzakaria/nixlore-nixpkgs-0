From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kafka-python: re-init at 2.3.2
Date: Fri, 12 Jun 2026 04:08:04 +0000
Message-ID: <441688.rc3400599748@nixpkgs.nixlore.dev>
In-Reply-To: <441688.patch.0f74ce6cef17@nixpkgs.nixlore.dev>
References: <441688@nixpkgs.nixlore.dev> <441688.patch.0f74ce6cef17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441688#discussion_r3400599748
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kafka-python/default.nix b/pkgs/development/python-modules/kafka-python/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  pytestCheckHook,
> +  pytest-mock,
> +  pytest-timeout,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "kafka-python";
> +  version = "2.2.15";

```suggestion
  version = "2.3.2";
```
see https://github.com/NixOS/nixpkgs/issues/530656
