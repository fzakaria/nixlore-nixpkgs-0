From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycurl-requests: init at 0.5.0
Date: Wed, 17 Sep 2025 14:58:06 +0000
Message-ID: <443760.rc2355829957@nixpkgs.nixlore.dev>
In-Reply-To: <443760.patch.5413138246b0@nixpkgs.nixlore.dev>
References: <443760@nixpkgs.nixlore.dev> <443760.patch.5413138246b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443760#discussion_r2355829957
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycurl-requests/default.nix b/pkgs/development/python-modules/pycurl-requests/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    setuptools
> +  ];
> +
> +  dependencies = [
> +    chardet
> +    pycurl
> +  ];
> +

```suggestion
nativeCheckInputs = [ pytestCheckHook ];
```
