From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: add optional runtime tool dependencies
Date: Sun, 17 May 2026 19:46:45 +0000
Message-ID: <521332.rc3255377905@nixpkgs.nixlore.dev>
In-Reply-To: <521332.patch.bc3ad25c5c64@nixpkgs.nixlore.dev>
References: <521332@nixpkgs.nixlore.dev> <521332.patch.bc3ad25c5c64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521332#discussion_r3255377905
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -30,6 +47,20 @@ stdenv.mkDerivation (
>          "assets/prod/black-macos-1024.png"
>        else
>          "assets/prod/black-universal-1024.png";
> +    azureDevOpsPackage = azure-cli.withExtensions [ azure-cli-extensions.azure-devops ];

Lets inline this into runtimePackages
