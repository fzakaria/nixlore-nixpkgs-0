From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: unbreak darwin
Date: Wed, 18 Nov 2026 21:23:34 +0000
Message-ID: <590037.rc4621046320@nixpkgs.nixlore.dev>
In-Reply-To: <590037.patch.e64e7ef26784@nixpkgs.nixlore.dev>
References: <590037@nixpkgs.nixlore.dev> <590037.patch.e64e7ef26784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590037#discussion_r4621046320
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flexget/package.nix b/pkgs/by-name/fl/flexget/package.nix
> @@ -24,57 +24,63 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      hatch-requirements-txt
>    ];
>  
> -  dependencies = with python3Packages; [
> -    # See https://github.com/Flexget/Flexget/blob/master/pyproject.toml
> -    # and https://github.com/Flexget/Flexget/blob/develop/requirements.txt

requirements.txt seems to not exist anymore, 404 error
