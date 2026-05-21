From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.23.5 -> 0.23.7
Date: Thu, 21 May 2026 20:20:27 +0000
Message-ID: <521232.rc3284084589@nixpkgs.nixlore.dev>
In-Reply-To: <521232.rc3268270058@nixpkgs.nixlore.dev>
References: <521232@nixpkgs.nixlore.dev> <521232.rc3268270058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521232#discussion_r3284084589
X-GitHub-Login: tbutter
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

this has new failing tests in the darwin sandbox. i'll skip those...
