From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chai: drop
Date: Mon, 08 Jun 2026 09:37:16 +0000
Message-ID: <529152.rc3372138933@nixpkgs.nixlore.dev>
In-Reply-To: <529152.rc3369691550@nixpkgs.nixlore.dev>
References: <529152@nixpkgs.nixlore.dev> <529152.rc3369691550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529152#discussion_r3372138933
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chai/default.nix b/pkgs/development/python-modules/chai/default.nix
> @@ -22,8 +27,11 @@ buildPythonPackage rec {
>        --replace "assert_equals" "assert_equal"
>    '';
>  
> +  pythonImportsCheck = [ "chai" ];
> +
>    meta = {
> +    homepage = "https://github.com/agoragames/chai";

Should i drop it instead? this is also a leaf package too. IMO its a good idea to do so.
