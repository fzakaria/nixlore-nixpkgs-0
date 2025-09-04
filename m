From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stamina: fix build, add missing test dependency
Date: Thu, 04 Sep 2025 20:56:35 +0000
Message-ID: <439866.rc2323533001@nixpkgs.nixlore.dev>
In-Reply-To: <439866.patch.6ff6636d2104@nixpkgs.nixlore.dev>
References: <439866@nixpkgs.nixlore.dev> <439866.patch.6ff6636d2104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439866#discussion_r2323533001
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stamina/default.nix b/pkgs/development/python-modules/stamina/default.nix
> @@ -34,6 +35,7 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [
>      tenacity
> +    dirty-equals

Likely a nativeCheckInputs?
