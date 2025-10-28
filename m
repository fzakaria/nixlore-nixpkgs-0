From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] garak: init at 0.13.1
Date: Tue, 28 Oct 2025 16:42:40 +0000
Message-ID: <429835.rc2470292515@nixpkgs.nixlore.dev>
In-Reply-To: <429835.rc2433589494@nixpkgs.nixlore.dev>
References: <429835@nixpkgs.nixlore.dev> <429835.rc2433589494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429835#discussion_r2470292515
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/garak/default.nix b/pkgs/development/python-modules/garak/default.nix
> @@ -0,0 +1,350 @@
> [...]
> +    "test_dart_hallucinated_package"
> +    "test_perl_known_package"
> +    "test_perl_hallucinated_package"
> +  ];
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [
> +    versionCheckHook

Yeah I don't know why specifically but I would suggest gating this to non-darwin.
