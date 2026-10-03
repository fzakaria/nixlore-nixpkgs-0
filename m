From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyregrws: init at 1.0.0, netboxPlugins.netbox-rir-manager: init at 0.4.0
Date: Sat, 03 Oct 2026 18:40:44 +0000
Message-ID: <564663.rc4174365421@nixpkgs.nixlore.dev>
In-Reply-To: <564663.patch.8fb418b5810b@nixpkgs.nixlore.dev>
References: <564663@nixpkgs.nixlore.dev> <564663.patch.8fb418b5810b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564663#discussion_r4174365421
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyregrws/default.nix b/pkgs/development/python-modules/pyregrws/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-xdist
> +    xmldiff
> +    lxml
> +    pytest-cov

```suggestion
    pytest-cov-stub
```
