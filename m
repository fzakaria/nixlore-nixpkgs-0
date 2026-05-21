From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.23.5 -> 0.23.7
Date: Thu, 21 May 2026 19:24:35 +0000
Message-ID: <521232.rc3283779375@nixpkgs.nixlore.dev>
In-Reply-To: <521232.rc3268265143@nixpkgs.nixlore.dev>
References: <521232@nixpkgs.nixlore.dev> <521232.rc3268265143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521232#discussion_r3283779375
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
> @@ -59,6 +60,7 @@ buildPythonPackage rec {
>    nativeCheckInputs = [
>      addBinToPathHook
>      writableTmpDirAsHomeHook
> +    bash

i added it to fix the test, but didn't work and later forgot about it.
