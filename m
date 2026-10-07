From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio: modernize, simplify, and remove unused dependency
Date: Wed, 07 Oct 2026 16:46:54 +0000
Message-ID: <571327.rc4209561136@nixpkgs.nixlore.dev>
In-Reply-To: <571327.rc4208745653@nixpkgs.nixlore.dev>
References: <571327@nixpkgs.nixlore.dev> <571327.rc4208745653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571327#discussion_r4209561136
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
> @@ -211,9 +200,7 @@ let
>      gr-modtool = {
>        cmakeEnableFlag = "GR_MODTOOL";
>        pythonRuntime = with python.pkgs; [
> -        setuptools
>          click
> -        click-plugins

there were about 20 CLIs in the `$out/bin,` after removing the 'unused' deps, i observed no import errors or module not found error. So, i think this should be fine.
