From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.20.0 -> 0.22.6
Date: Sun, 08 Mar 2026 14:53:24 +0000
Message-ID: <497851.rc2901936154@nixpkgs.nixlore.dev>
In-Reply-To: <497851.patch.c9c2ddb57f07@nixpkgs.nixlore.dev>
References: <497851@nixpkgs.nixlore.dev> <497851.patch.c9c2ddb57f07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497851#discussion_r2901936154
X-GitHub-Login: SamLukeYes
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

It is also caused by https://github.com/xonsh/xonsh/issues/5569, but curiously I didn't run into the failure when testing with python 3.12
