From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crypt4gh: init at 1.7
Date: Tue, 02 Sep 2025 16:29:02 +0000
Message-ID: <439484.rc2316605965@nixpkgs.nixlore.dev>
In-Reply-To: <439484.patch.ff959099ad5a@nixpkgs.nixlore.dev>
References: <439484@nixpkgs.nixlore.dev> <439484.patch.ff959099ad5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439484#discussion_r2316605965
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crypt4gh/default.nix b/pkgs/development/python-modules/crypt4gh/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  postInstall = ''
> +      installShellCompletion --bash --name crypt4gh.bash $src/completions/crypt4gh.bash
> +      installShellCompletion --bash --name crypt4gh-debug.bash $src/completions/crypt4gh-debug.bash
> +      installShellCompletion --bash --name crypt4gh-keygen.bash $src/completions/crypt4gh-keygen.bash
> +  '';
> +
> +  nativeCheckInputs = [ bats openssh ];

```suggestion
  nativeInstallCheckInputs = [ bats openssh ];
```
