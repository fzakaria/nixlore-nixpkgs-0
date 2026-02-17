From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.argostranslate: modernize, update, and enable tests
Date: Tue, 17 Feb 2026 19:40:26 +0000
Message-ID: <491472.rc2818750285@nixpkgs.nixlore.dev>
In-Reply-To: <491472.rc2818740266@nixpkgs.nixlore.dev>
References: <491472@nixpkgs.nixlore.dev> <491472.rc2818740266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491472#discussion_r2818750285
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/argostranslate/default.nix b/pkgs/development/python-modules/argostranslate/default.nix
> @@ -43,7 +48,10 @@ buildPythonPackage rec {
>        --replace "==" ">="
>    '';

If pinning stanza bothers you, `pythonRelaxDeps = [ "stanza" ];`
