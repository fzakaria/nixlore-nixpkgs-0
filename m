From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] weblate: 5.14.3 -> 5.15.1, python3Packages.translate-toolkit: 3.16.1 -> 3.17.5, python3Packages.(unicode-segmentation-rs|pyaskalono): init
Date: Fri, 26 Dec 2025 15:07:12 +0000
Message-ID: <474309.rc2648354093@nixpkgs.nixlore.dev>
In-Reply-To: <474309.patch.d1909c63c3ff@nixpkgs.nixlore.dev>
References: <474309@nixpkgs.nixlore.dev> <474309.patch.d1909c63c3ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474309#discussion_r2648354093
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unicode-segmentation-rs/default.nix b/pkgs/development/python-modules/unicode-segmentation-rs/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +      "--generate-lockfile"
> +    ];
> +  };
> +
> +  meta = {
> +    description = "Python bindings for the Rust unicode-segmentation and unicode-width crates";
> +    homepage = "https://github.com/WeblateOrg/unicode-segmentation-rs/";
> +    changelog = "https://github.com/WeblateOrg/unicode-segmentation-rs/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/WeblateOrg/unicode-segmentation-rs/releases/tag/${src.tag}";
```
