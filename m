From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.beets: plugin improvements
Date: Thu, 16 Jul 2026 11:38:04 +0000
Message-ID: <541746.rc3595064829@nixpkgs.nixlore.dev>
In-Reply-To: <541746.rc3594162357@nixpkgs.nixlore.dev>
References: <541746@nixpkgs.nixlore.dev> <541746.rc3594162357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541746#discussion_r3595064829
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
> @@ -275,7 +275,12 @@ buildPythonPackage (finalAttrs: {
>          bench.testPaths = [ ];
>          bpd = { };
>          bpm.testPaths = [ ];
> -        bpsync.testPaths = [ ];
> +        bpsync = {
> +          # The plugin is non-functional because the Beatport API it uses has
> +          # been retired. See https://github.com/beetbox/beets/issues/3862.
> +          singlePluginTest = false;

> > Already fixed.
> 
> As I said - it should not even appear in the commit history.

This review comment is not resolved!
