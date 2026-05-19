From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.23.5 -> 0.23.7
Date: Tue, 19 May 2026 17:27:02 +0000
Message-ID: <521232.rc3268270058@nixpkgs.nixlore.dev>
In-Reply-To: <521232.patch.b3b4645f0cf7@nixpkgs.nixlore.dev>
References: <521232@nixpkgs.nixlore.dev> <521232.patch.b3b4645f0cf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521232#discussion_r3268270058
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
> @@ -109,6 +111,10 @@ buildPythonPackage rec {
>      # flaky tests in test_vc.py
>      "test_vc_get_branch"
>      "test_dirty_working_directory"
> +
> +    # fails on sandbox
> +    "test_foreign_shell_data_show_output_forwards_script_stdout"
> +    "test_foreign_shell_data_default_silently_swallows_script_output"

These tests are fixed in https://github.com/xonsh/xonsh/pull/6431. Please bump to 0.23.7.
