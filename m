From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: remove `disabled = pythonOlder` where it's matching only removed Python
Date: Sat, 19 Jul 2025 11:04:53 +0000
Message-ID: <426616.rc2217286189@nixpkgs.nixlore.dev>
In-Reply-To: <426616.rc2217282018@nixpkgs.nixlore.dev>
References: <426616@nixpkgs.nixlore.dev> <426616.rc2217282018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426616#discussion_r2217286189
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/abjad/default.nix b/pkgs/development/python-modules/abjad/default.nix
> @@ -19,7 +19,6 @@ buildPythonPackage rec {
>  
>    # see issue upstream indicating Python 3.12 support will come
>    # with version 3.20: https://github.com/Abjad/abjad/issues/1574
> -  disabled = pythonOlder "3.10" || pythonAtLeast "3.12";

Dang, I need to add `;` to the filter
