From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cutadapt: init at 5.2
Date: Fri, 21 Nov 2025 11:51:53 +0000
Message-ID: <463556.rc2549515783@nixpkgs.nixlore.dev>
In-Reply-To: <463556.patch.2e34091d91ad@nixpkgs.nixlore.dev>
References: <463556@nixpkgs.nixlore.dev> <463556.patch.2e34091d91ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463556#discussion_r2549515783
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cutadapt/package.nix b/pkgs/by-name/cu/cutadapt/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    setuptools
> +    setuptools-scm
> +    cython
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "marcelm";
> +    repo = pname;

```suggestion
    repo = "cutadapt";
```
do not reuse pname
