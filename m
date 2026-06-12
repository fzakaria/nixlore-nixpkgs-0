From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.modularServiceCompliance: init
Date: Fri, 12 Jun 2026 15:48:30 +0000
Message-ID: <531062.rc3404566007@nixpkgs.nixlore.dev>
In-Reply-To: <531062.patch.43908e0d124b@nixpkgs.nixlore.dev>
References: <531062@nixpkgs.nixlore.dev> <531062.patch.43908e0d124b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531062#discussion_r3404566007
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -737,4 +729,92 @@ Notable attributes:
> [...]
> +      checkDrv = machine.config.system.build.toplevel;
> +    };
> +  mkTest =
> +    { name, services, testExe }:
> +    runTest {
> +      _class = "nixosTest";
> +      inherit name;
> +      nodes.machine.system.services = services;

could support both qemu `nodes` and nspawn `containers` for this nixos case
