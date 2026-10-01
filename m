From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildstream-plugins-community: init at 2.3.3
Date: Thu, 01 Oct 2026 21:17:38 +0000
Message-ID: <510072.rc4160579538@nixpkgs.nixlore.dev>
In-Reply-To: <510072.patch.5c51708c8c96@nixpkgs.nixlore.dev>
References: <510072@nixpkgs.nixlore.dev> <510072.patch.5c51708c8c96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510072#discussion_r4160579538
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/buildstream-plugins-community.nix b/nixos/tests/buildstream-plugins-community.nix
> @@ -0,0 +1,89 @@
> [...]
> +    "workspace.py::test_open"
> +  ];
> +
> +  # `buildstream`'s own `bst` entry point bakes its dependencies' site-packages
> +  # directories directly into that script (via `site.addsitedir`), rather than
> +  # exposing them under `${buildstream}/${python3.sitePackages}`; `toPythonModule`
> +  # is needed to pull `buildstream` and its dependencies into a shared
> +  # environment that `pytest` can import from.

```suggestion
```
