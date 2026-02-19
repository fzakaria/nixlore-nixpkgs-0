From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stestrCheckHook: init
Date: Thu, 19 Feb 2026 22:15:19 +0000
Message-ID: <489221.rc2830418293@nixpkgs.nixlore.dev>
In-Reply-To: <489221.patch.3e0e730e1362@nixpkgs.nixlore.dev>
References: <489221@nixpkgs.nixlore.dev> <489221.patch.3e0e730e1362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489221#discussion_r2830418293
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-heatclient/default.nix b/pkgs/development/python-modules/python-heatclient/default.nix
> @@ -51,37 +56,73 @@ buildPythonPackage rec {
> [...]
> +    "heatclient.tests.unit.test_shell.ShellTestToken.test_stack_create_param_file"
> +    "heatclient.tests.unit.test_template_utils.TestGetTemplateContents.test_get_template_contents_parse_error"
> +    "heatclient.tests.unit.test_utils.TestURLFunctions.test_normalise_file_path_to_url_absolute"
> +    "heatclient.tests.unit.test_shell.ShellTestUserPass.test_stack_create_only_param_file"
> +    "heatclient.tests.unit.test_template_utils.ShellEnvironmentTest.test_process_environment_file"
> +    "heatclient.tests.unit.test_shell.ShellTestToken.test_stack_create_only_param_file"
> +    "heatclient.tests.unit.test_template_utils.ShellEnvironmentTest.test_process_environment_relative_file"
> +    "heatclient.tests.unit.test_template_utils.ShellEnvironmentTest.test_process_environment_relative_file_up"

eg: does line 94 already cover 95 here? if so, can we avoid this?
