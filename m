From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wahay: init at 0.2
Date: Thu, 31 Jul 2025 17:34:56 +0000
Message-ID: <429517.rc2245998958@nixpkgs.nixlore.dev>
In-Reply-To: <429517.patch.f3245b67d085@nixpkgs.nixlore.dev>
References: <429517@nixpkgs.nixlore.dev> <429517.patch.f3245b67d085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429517#discussion_r2245998958
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wahay/package.nix b/pkgs/by-name/wa/wahay/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  nativeBuildInputs = [
> +    gnumake
> +    pkg-config
> +    rubyPackages.sass
> +    installShellFiles
> +    wrapGAppsHook3
> +  ];
> +

Still needed for the tests to pass successfully:

```suggestion

  nativeCheckInputs = [
    writableTmpDirAsHomeHook
  ];

```
