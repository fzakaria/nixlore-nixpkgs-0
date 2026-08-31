From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] daqp: init at 0.9.1, python3Packages.daqp: 0.8.4 -> 0.9.1, tsid: add daqp support
Date: Mon, 31 Aug 2026 20:01:12 +0000
Message-ID: <542223.rc3897909300@nixpkgs.nixlore.dev>
In-Reply-To: <542223.rc3897590900@nixpkgs.nixlore.dev>
References: <542223@nixpkgs.nixlore.dev> <542223.rc3897590900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542223#discussion_r3897909300
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/daqp/default.nix b/pkgs/development/python-modules/daqp/default.nix
> @@ -9,21 +9,20 @@
>  }:
>  buildPythonPackage (finalAttrs: {
>    pname = "daqp";
> -  version = "0.8.4";
> +  version = "0.9.1";
>    pyproject = true;
>  
>    src = fetchFromGitHub {

This is exactly what the first version of this PR what trying, but doing so I noticed an upstream typo that was breaking for us: https://github.com/darnstrom/daqp/issues/178

Then the author mentioned this may happen again, even voluntarily.

Therefore I'm not sure what is the best solution here. What do you think ?
