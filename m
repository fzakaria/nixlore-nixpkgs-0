From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.angr: 9.2.193 -> 9.2.197
Date: Thu, 05 Feb 2026 22:56:34 +0000
Message-ID: <487341.rc2771505198@nixpkgs.nixlore.dev>
In-Reply-To: <487341.r3759855371@nixpkgs.nixlore.dev>
References: <487341@nixpkgs.nixlore.dev> <487341.r3759855371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341#discussion_r2771505198
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-insta/default.nix b/pkgs/development/python-modules/pytest-insta/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-kXsKM84yXdGE89KxUtxT2mINmS2lXkuEqB6a9oXZqGo=";
> +  };
> +
> +  build-system = [ poetry-core ];
> +
> +  dependencies = [
> +    pytest

To be able to override `pytest`.

```suggestion

  buildInput = [ pytest ];

  dependencies = [
```
