From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.beets: 2.11.0 -> 2.12.0
Date: Mon, 22 Jun 2026 17:12:13 +0000
Message-ID: <534285.rc3454110602@nixpkgs.nixlore.dev>
In-Reply-To: <534285.rc3453926731@nixpkgs.nixlore.dev>
References: <534285@nixpkgs.nixlore.dev> <534285.rc3453926731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534285#discussion_r3454110602
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets-filetote/default.nix b/pkgs/development/python-modules/beets-filetote/default.nix
> @@ -71,10 +61,11 @@ buildPythonPackage (finalAttrs: {
>      writableTmpDirAsHomeHook
>    ];
>  
> -  pytestFlags = [
> -    # This is the same as:
> -    #   -r fEs
> -    "-rfEs"
> +  disabledTests = [

That's an optimistic assumption that the tests will be fixed by then :). Let's give a day or two for upstream to reply to the issue.
