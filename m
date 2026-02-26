From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mitmproxy: move aioquic v1.2.0 to top-level definitions
Date: Thu, 26 Feb 2026 21:25:21 +0000
Message-ID: <494462.rc2861361184@nixpkgs.nixlore.dev>
In-Reply-To: <494462.patch.ef7a1aaacc26@nixpkgs.nixlore.dev>
References: <494462@nixpkgs.nixlore.dev> <494462.patch.ef7a1aaacc26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494462#discussion_r2861361184
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
> @@ -81,7 +67,7 @@ buildPythonPackage rec {
>    build-system = [ setuptools ];
>  
>    dependencies = [
> -    aioquic'
> +    aioquic_1_2_0

```suggestion
    aioquic_1_2
```
