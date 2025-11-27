From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.georss-client: 0.18 -> 0.19
Date: Thu, 27 Nov 2025 20:02:48 +0000
Message-ID: <463829.rc2569884461@nixpkgs.nixlore.dev>
In-Reply-To: <463829.patch.f4eea1d87cee@nixpkgs.nixlore.dev>
References: <463829@nixpkgs.nixlore.dev> <463829.patch.f4eea1d87cee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463829#discussion_r2569884461
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/georss-client/default.nix b/pkgs/development/python-modules/georss-client/default.nix
> @@ -1,49 +1,52 @@
> [...]
>    nativeCheckInputs = [ pytestCheckHook ];
>  
>    pythonImportsCheck = [ "georss_client" ];
>  
> -  meta = with lib; {
> -    broken = lib.versionAtLeast xmltodict.version "1";
> +  meta = {
> +    broken = lib.versionOlder xmltodict.version "1";

```suggestion
```
We ship a compatible version.
