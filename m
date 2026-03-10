From: "anki-code" <anki-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.20.0 -> 0.22.6
Date: Tue, 10 Mar 2026 18:22:49 +0000
Message-ID: <497851.rc2913635364@nixpkgs.nixlore.dev>
In-Reply-To: <497851.rc2901936154@nixpkgs.nixlore.dev>
References: <497851@nixpkgs.nixlore.dev> <497851.rc2901936154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497851#discussion_r2913635364
X-GitHub-Login: anki-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
> @@ -79,9 +79,13 @@ buildPythonPackage rec {
>      "test_man_completion"
>      "test_vc_get_branch"
>  
> +    # fails on python 3.13+
> +    "test_on_command_not_found_replacement"

Ok, I've fixed all tests that I've found in https://github.com/xonsh/xonsh/pull/6132
I'm going to issue a fix release.
