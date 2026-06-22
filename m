From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.openstack*: updates
Date: Mon, 22 Jun 2026 09:30:36 +0000
Message-ID: <522035.rc3451134650@nixpkgs.nixlore.dev>
In-Reply-To: <522035.rc3427665066@nixpkgs.nixlore.dev>
References: <522035@nixpkgs.nixlore.dev> <522035.rc3427665066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522035#discussion_r3451134650
X-GitHub-Login: SuperSandro2000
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

We disable tests all the time in openstack software as some part somewhere is usually not compatible with all libraries as we otherwise could never update.
