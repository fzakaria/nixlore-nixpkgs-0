From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.formats.vimAtoms: init
Date: Mon, 22 Sep 2025 22:01:01 +0000
Message-ID: <442722.rc2370396989@nixpkgs.nixlore.dev>
In-Reply-To: <442722.patch.da23c01b40bb@nixpkgs.nixlore.dev>
References: <442722@nixpkgs.nixlore.dev> <442722.patch.da23c01b40bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442722#discussion_r2370396989
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
> @@ -921,6 +921,46 @@ runBuildTests {
> [...]
>    };
>  
> +  vimAtoms = shouldPass rec {
> +    format = formats.vim { };
> +    input = {
> +      attrs.foo = "woot";
> +      false = false;
> +      float = 3.141001; # # TODO: retest on smaller floats, ex `3.14`

could you please add a test-line with your remaining TODO
