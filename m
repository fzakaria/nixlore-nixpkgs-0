From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Migrate to stestrCheckHook
Date: Wed, 05 Aug 2026 13:41:40 +0000
Message-ID: <549305.rc3721051842@nixpkgs.nixlore.dev>
In-Reply-To: <549305.patch.c5caebd3c5ef@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev> <549305.patch.c5caebd3c5ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305#discussion_r3721051842
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ironicclient/default.nix b/pkgs/development/python-modules/python-ironicclient/default.nix
> @@ -60,27 +60,23 @@ buildPythonPackage rec {
> [...]
> +    "ironicclient.tests.unit.osc.v1.test_baremetal_chassis.TestChassisCreate.test_chassis_create_with_description"
> +    "ironicclient.tests.unit.osc.v1.test_baremetal_chassis.TestChassisCreate.test_chassis_create_with_extra"
> +    "ironicclient.tests.unit.osc.v1.test_baremetal_chassis.TestChassisCreate.test_chassis_create_with_uuid"
> +    "ironicclient.tests.unit.osc.v1.test_baremetal_conductor.TestBaremetalConductorShow.test_conductor_show"
> +    "ironicclient.tests.unit.osc.v1.test_baremetal_node.TestBaremetalCreate"
> +    "ironicclient.tests.unit.osc.v1.test_baremetal_node.TestBaremetalShow.test_baremetal_show"
> +    "ironicclient.tests.unit.osc.v1.test_baremetal_node.TestNodeHistoryEventGet.test_baremetal_node_history_list"
> +  ];

going to clean up that in another PR
