From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.setproctitle: 1.3.6 -> 1.3.7
Date: Tue, 23 Sep 2025 07:26:54 +0000
Message-ID: <444696.rc2371422661@nixpkgs.nixlore.dev>
In-Reply-To: <444696.rc2366695984@nixpkgs.nixlore.dev>
References: <444696@nixpkgs.nixlore.dev> <444696.rc2366695984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444696#discussion_r2371422661
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setproctitle/default.nix b/pkgs/development/python-modules/setproctitle/default.nix
> @@ -5,31 +5,35 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "setproctitle";
> -  version = "1.3.6";
> +  version = "1.3.7";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.6";

Removed
