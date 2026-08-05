From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Migrate to stestrCheckHook
Date: Wed, 05 Aug 2026 13:46:10 +0000
Message-ID: <549305.rc3721087544@nixpkgs.nixlore.dev>
In-Reply-To: <549305.patch.e9389aef3fa0@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev> <549305.patch.e9389aef3fa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305#discussion_r3721087544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-cinderclient/default.nix b/pkgs/development/python-modules/python-cinderclient/default.nix
> @@ -56,28 +56,22 @@ buildPythonPackage rec {
> [...]
> -      cinderclient.tests.unit.test_client.ClientTest.test_sessionclient_request_method_raises_overlimit
> -      cinderclient.tests.unit.test_shell.ShellTest.test_password_prompted
> -      cinderclient.tests.unit.test_shell.TestLoadVersionedActions.test_load_versioned_actions_with_help
> -    ")
> -
> -    runHook postCheck
> -  '';
> +    "cinderclient.tests.unit.test_client.ClientTest.test_keystone_request_raises_auth_failure_exception"

same as ironicclient
