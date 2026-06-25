From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] motioneye: 0.43.1 -> 0.44.0
Date: Thu, 25 Jun 2026 10:45:46 +0000
Message-ID: <535230.rc3473771361@nixpkgs.nixlore.dev>
In-Reply-To: <535230.patch.75e6236ca1e8@nixpkgs.nixlore.dev>
References: <535230@nixpkgs.nixlore.dev> <535230.patch.75e6236ca1e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535230#discussion_r3473771361
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tornado/default.nix b/pkgs/development/python-modules/tornado/default.nix
> @@ -20,14 +20,14 @@
>  
>  buildPythonPackage rec {
>    pname = "tornado";
> -  version = "6.5.4";
> +  version = "6.5.7";

Motioneye requires this bump

https://github.com/motioneye-project/motioneye/blob/0.44.0/pyproject.toml#L9
