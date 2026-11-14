From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mitmproxy: move aioquic v1.2.0 to top-level definitions
Date: Sat, 14 Nov 2026 21:48:35 +0000
Message-ID: <494462.rc4575780781@nixpkgs.nixlore.dev>
In-Reply-To: <494462.patch.ef7a1aaacc26@nixpkgs.nixlore.dev>
References: <494462@nixpkgs.nixlore.dev> <494462.patch.ef7a1aaacc26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494462#discussion_r4575780781
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
> @@ -81,7 +67,7 @@ buildPythonPackage rec {
>    build-system = [ setuptools ];
>  
>    dependencies = [
> -    aioquic'

This wasn't allowed either.
