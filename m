From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autosuspend: 8.0.0 -> 9.0.0
Date: Thu, 14 Aug 2025 14:05:01 +0000
Message-ID: <431847.rc2276739569@nixpkgs.nixlore.dev>
In-Reply-To: <431847.patch.444831ea24b2@nixpkgs.nixlore.dev>
References: <431847@nixpkgs.nixlore.dev> <431847.patch.444831ea24b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431847#discussion_r2276739569
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autosuspend/package.nix b/pkgs/by-name/au/autosuspend/package.nix
> @@ -7,7 +7,7 @@
>  
>  python3.pkgs.buildPythonApplication rec {
>    pname = "autosuspend";
> -  version = "8.0.0";
> +  version = "9.0.0";
>    pyproject = true;
>  
>    disabled = python3.pythonOlder "3.10";

Support for Python 3.10 has been dropped.
