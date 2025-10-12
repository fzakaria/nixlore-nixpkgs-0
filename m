From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ffmpy: 0.6.2 -> 1.0.0
Date: Sun, 12 Oct 2025 15:05:06 +0000
Message-ID: <450936.rc2424295917@nixpkgs.nixlore.dev>
In-Reply-To: <450936.patch.51d66802f664@nixpkgs.nixlore.dev>
References: <450936@nixpkgs.nixlore.dev> <450936.patch.51d66802f664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450936#discussion_r2424295917
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffmpy/default.nix b/pkgs/development/python-modules/ffmpy/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage rec {
>    pname = "ffmpy";
> -  version = "0.6.2";
> +  version = "0.6.3";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8.1";

```suggestion
  disabled = pythonOlder "3.9";
```
