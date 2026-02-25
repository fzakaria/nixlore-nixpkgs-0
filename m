From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mitmproxy: fix build error and aioquic dependency issue
Date: Wed, 25 Feb 2026 21:22:13 +0000
Message-ID: <494138.rc2855571971@nixpkgs.nixlore.dev>
In-Reply-To: <494138.patch.5b77ac046cb8@nixpkgs.nixlore.dev>
References: <494138@nixpkgs.nixlore.dev> <494138.patch.5b77ac046cb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494138#discussion_r2855571971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
> @@ -50,19 +65,23 @@ buildPythonPackage rec {
> [...]
> +    "wsproto"
>    ];
>  
>    build-system = [ setuptools ];
>  
>    dependencies = [
> -    aioquic
> +    aioquic-1_2_0

```suggestion
    aioquic'
```
