From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.openstack*: updates
Date: Wed, 17 Jun 2026 11:21:56 +0000
Message-ID: <522035.rc3427697067@nixpkgs.nixlore.dev>
In-Reply-To: <522035.rc3427665066@nixpkgs.nixlore.dev>
References: <522035@nixpkgs.nixlore.dev> <522035.rc3427665066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522035#discussion_r3427697067
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-openstackclient/default.nix b/pkgs/development/python-modules/python-openstackclient/default.nix
> @@ -76,12 +77,14 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    hacking
>      requests-mock
>      stestrCheckHook
>    ];
>  
>    disabledTestsRegex = [
>      "openstackclient.tests.unit.common.test_module.TestModuleList*"
> +    "openstackclient.tests.unit.common.test_clientmanager.TestClientManager*"

@SuperSandro2000 how does this fulfil the [backport criteria](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases)?
