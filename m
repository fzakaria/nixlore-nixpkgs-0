From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.libdebug: init at 0.9.0
Date: Mon, 29 Dec 2025 23:25:29 +0000
Message-ID: <469398.rc2651933465@nixpkgs.nixlore.dev>
In-Reply-To: <469398.patch.0559d6b958f3@nixpkgs.nixlore.dev>
References: <469398@nixpkgs.nixlore.dev> <469398.patch.0559d6b958f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469398#discussion_r2651933465
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libdebug/default.nix b/pkgs/development/python-modules/libdebug/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  propagatedBuildInputs = [
> +    psutil
> +    pyelftools
> +    requests
> +    prompt-toolkit
> +    nanobind
> +    typing-extensions
> +  ];

```suggestion
  dependencies = [
    psutil
    pyelftools
    requests
    prompt-toolkit
    nanobind
    typing-extensions
  ];
```
