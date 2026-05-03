From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] simplelogin: init module and package
Date: Sun, 03 May 2026 14:58:41 +0000
Message-ID: <515907.rc3178289720@nixpkgs.nixlore.dev>
In-Reply-To: <515907.patch.d9d25b5435c3@nixpkgs.nixlore.dev>
References: <515907@nixpkgs.nixlore.dev> <515907.patch.d9d25b5435c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515907#discussion_r3178289720
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/newrelic-telemetry-sdk/default.nix b/pkgs/development/python-modules/newrelic-telemetry-sdk/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  postPatch = ''
> +    sed -i 's/strict=True,//g' src/newrelic_telemetry_sdk/client.py
> +  '';
> +
> +  nativeBuildInputs = [
> +    pythonRelaxDepsHook
> +  ];

```suggestion
```
