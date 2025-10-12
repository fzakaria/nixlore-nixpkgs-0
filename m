From: "chuckorde" <chuckorde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] specify-cli: init at 0.0.19
Date: Sun, 12 Oct 2025 19:41:22 +0000
Message-ID: <451163.rc2424828961@nixpkgs.nixlore.dev>
In-Reply-To: <451163.rc2423198424@nixpkgs.nixlore.dev>
References: <451163@nixpkgs.nixlore.dev> <451163.rc2423198424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451163#discussion_r2424828961
X-GitHub-Login: chuckorde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/specify-cli/package.nix b/pkgs/by-name/specify-cli/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    platformdirs
> +    readchar
> +    truststore
> +  ];
> +
> +  pythonImportsCheck = [ "specify_cli" ];
> +
> +  meta = with lib; {

Updated: removed `with lib`.
