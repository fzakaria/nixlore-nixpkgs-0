From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynmeagps: 1.0.54 -> 1.0.56
Date: Mon, 20 Oct 2025 18:09:41 +0000
Message-ID: <453071.rc2445751550@nixpkgs.nixlore.dev>
In-Reply-To: <453071.patch.86da6ff62b01@nixpkgs.nixlore.dev>
References: <453071@nixpkgs.nixlore.dev> <453071.patch.86da6ff62b01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453071#discussion_r2445751550
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynmeagps/default.nix b/pkgs/development/python-modules/pynmeagps/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pynmeagps";
> -  version = "1.0.54";
> +  version = "1.0.55";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.10";
```
