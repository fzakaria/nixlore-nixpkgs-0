From: "dwoffinden" <dwoffinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.regex: rework
Date: Thu, 23 Oct 2025 19:58:41 +0000
Message-ID: <454008.rc2457060334@nixpkgs.nixlore.dev>
In-Reply-To: <454008.rc2446266845@nixpkgs.nixlore.dev>
References: <454008@nixpkgs.nixlore.dev> <454008.rc2446266845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454008#discussion_r2457060334
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/regex/default.nix b/pkgs/development/python-modules/regex/default.nix
> @@ -24,13 +30,15 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "regex" ];
>  
> -  meta = with lib; {
> +  passthru.updateScript = nix-update-script { };

Thanks, removed
