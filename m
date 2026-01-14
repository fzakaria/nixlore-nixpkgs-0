From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: document systemd-nspawn test containers
Date: Wed, 14 Jan 2026 08:25:57 +0000
Message-ID: <479968.rc2689451843@nixpkgs.nixlore.dev>
In-Reply-To: <479968.r3659469833@nixpkgs.nixlore.dev>
References: <479968@nixpkgs.nixlore.dev> <479968.r3659469833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479968#discussion_r2689451843
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-script-prepend.py b/nixos/lib/test-script-prepend.py
> @@ -1,10 +1,11 @@
> [...]
>  # checked.
>  
> +import warnings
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
