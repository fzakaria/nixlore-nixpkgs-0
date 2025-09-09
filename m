From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radio-active: init at 2.9.1
Date: Tue, 09 Sep 2025 02:27:57 +0000
Message-ID: <441029.rc2331836841@nixpkgs.nixlore.dev>
In-Reply-To: <441029.patch.bb2ae01ef06e@nixpkgs.nixlore.dev>
References: <441029@nixpkgs.nixlore.dev> <441029.patch.bb2ae01ef06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441029#discussion_r2331836841
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radio-active/package.nix b/pkgs/by-name/ra/radio-active/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-ABdnGKauuwxMxVHEMIF7VwxTxcriUqs1XRwB1FYcYJY=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools-scm ];

```suggestion
  build-system = [ setuptools-scm ];
```
