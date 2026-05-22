From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.23.5 -> 0.23.7
Date: Fri, 22 May 2026 14:31:21 +0000
Message-ID: <521232.rc3289099279@nixpkgs.nixlore.dev>
In-Reply-To: <521232.patch.b3b4645f0cf7@nixpkgs.nixlore.dev>
References: <521232@nixpkgs.nixlore.dev> <521232.patch.b3b4645f0cf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521232#discussion_r3289099279
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
> @@ -83,6 +83,12 @@ buildPythonPackage rec {
> [...]
>      "test_colorize_file"
>      "test_complete_path_tilde_subdir_trailing_sep"
> +    "test_complete_inner_command_plain"
> +    "test_complete_inner_command_after_double_dash"
> +    "test_complete_inner_command_after_double_dash_empty"
> +    "test_complete_inner_command_after_flag_with_value"
> +    "test_complete_inner_command_after_long_flag_with_value"
> +    "test_complete_inner_command_after_env_assign"

Please only skip them on Darwin if they pass on Linux.
