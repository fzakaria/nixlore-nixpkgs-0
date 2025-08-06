From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynitrokey: 0.9.3 -> 0.10.0
Date: Wed, 06 Aug 2025 00:19:03 +0000
Message-ID: <431304.rc2255580958@nixpkgs.nixlore.dev>
In-Reply-To: <431304.patch.c37596bcd77b@nixpkgs.nixlore.dev>
References: <431304@nixpkgs.nixlore.dev> <431304.patch.c37596bcd77b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431304#discussion_r2255580958
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynitrokey/default.nix b/pkgs/development/python-modules/pynitrokey/default.nix
> @@ -2,87 +2,77 @@
> [...]
>    mainProgram = "nitropy";
>  in
>  
>  buildPythonPackage {
>    inherit pname version;
>    pyproject = true;
>  
> +  disabled = pythonOlder "3.10";

That's redundant. We don't have any relevant version older than that.
