From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: document systemd-nspawn test containers
Date: Wed, 14 Jan 2026 08:25:55 +0000
Message-ID: <479968.rc2689451755@nixpkgs.nixlore.dev>
In-Reply-To: <479968.r3659469833@nixpkgs.nixlore.dev>
References: <479968@nixpkgs.nixlore.dev> <479968.r3659469833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479968#discussion_r2689451755
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/__init__.py b/nixos/lib/test-driver/src/test_driver/__init__.py
> @@ -131,21 +169,33 @@ def main() -> None:
>      if args.junit_xml:
>          logger.add_logger(JunitXMLLogger(output_directory / args.junit_xml))
>  
> -    if not args.keep_vm_state:
> +    if not args.keep_machine_state:
>          logger.info("Machine state will be reset. To keep it, pass --keep-vm-state")

The log message still references the old flag `--keep-vm-state` but should reference the new flag `--keep-machine-state` for consistency.
```suggestion
        logger.info("Machine state will be reset. To keep it, pass --keep-machine-state")
```
