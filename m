From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qlever: init at 0.5.46
Date: Wed, 22 Apr 2026 06:39:42 +0000
Message-ID: <512128.rc3122020843@nixpkgs.nixlore.dev>
In-Reply-To: <512128.rc3122000580@nixpkgs.nixlore.dev>
References: <512128@nixpkgs.nixlore.dev> <512128.rc3122000580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512128#discussion_r3122020843
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-sse/default.nix b/pkgs/development/python-modules/requests-sse/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  build-system = [
> +    poetry-core
> +  ];
> +
> +  dependencies = [
> +    requests
> +  ];
> +

For some reason, tests are stuck here:

```
Check whether the following modules can be imported: requests_sse
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.13.12, pytest-9.0.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collected 18 items
```
