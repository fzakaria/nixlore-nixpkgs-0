From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] birdnet-analyzer: init at 2.4.0-unstable-2026-06-12
Date: Fri, 22 May 2026 23:12:23 +0000
Message-ID: <520144.rc3291584345@nixpkgs.nixlore.dev>
In-Reply-To: <520144.patch.f9ba059e1c84@nixpkgs.nixlore.dev>
References: <520144@nixpkgs.nixlore.dev> <520144.patch.f9ba059e1c84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520144#discussion_r3291584345
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/birdnet/default.nix b/pkgs/development/python-modules/birdnet/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  doCheck = false;
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  checkInputs = [
> +    pytest-cov

```suggestion
    pytest-cov-stub
```
