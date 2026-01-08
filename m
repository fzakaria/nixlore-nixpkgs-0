From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Thu, 08 Jan 2026 15:52:01 +0000
Message-ID: <478109.rc2672906316@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.d90e24b2385d@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.d90e24b2385d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2672906316
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-script-prepend.py b/nixos/lib/test-script-prepend.py
> @@ -4,7 +4,7 @@
>  from test_driver.debug import DebugAbstract
>  from test_driver.driver import Driver
>  from test_driver.vlan import VLan
> -from test_driver.machine import Machine
> +from test_driver.machine import BaseMachine, NspawnMachine, QemuMachine

Import of 'NspawnMachine' is not used.
Import of 'QemuMachine' is not used.
```suggestion
from test_driver.machine import BaseMachine
```
