From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cryptolyzer: 1.0.0 -> 1.0.2
Date: Thu, 01 Jan 2026 12:41:05 +0000
Message-ID: <475731.rc2656332765@nixpkgs.nixlore.dev>
In-Reply-To: <475731.rc2656073547@nixpkgs.nixlore.dev>
References: <475731@nixpkgs.nixlore.dev> <475731.rc2656073547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475731#discussion_r2656332765
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptolyzer/default.nix b/pkgs/development/python-modules/cryptolyzer/default.nix
> @@ -56,6 +56,10 @@ buildPythonPackage rec {
>      urllib3
>    ];
>  
> +  pythonRelaxDeps = [
> +    "cryptoparser"

Typical cases I see involves relaxing dependencies pinned to a older version and using it to unpin a newer version is not as common.  Plus, we can update the packages and actually satisfy the original requirements instead of just unpin it and call it good.
