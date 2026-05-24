From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.qtile{,-extras}: 0.35.0 -> 0.36.0
Date: Sun, 24 May 2026 10:28:24 +0000
Message-ID: <523156.rc3294264775@nixpkgs.nixlore.dev>
In-Reply-To: <523156.patch.f69ebe0945b1@nixpkgs.nixlore.dev>
References: <523156@nixpkgs.nixlore.dev> <523156.patch.f69ebe0945b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523156#discussion_r3294264775
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile-extras/default.nix b/pkgs/development/python-modules/qtile-extras/default.nix
> @@ -84,6 +84,11 @@ buildPythonPackage (finalAttrs: {
>      "test/widget/test_strava.py"
>    ];
>  
> +  pytestFlags = [
> +    "--reruns 3"
> +    "--reruns-delay 5"

That's nice to know these flags exist - could be helpful for many flaky tests issues in Nixpkgs :). Did you check if this helps with `test_visualiser` test disabled above?
