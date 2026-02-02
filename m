From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: document systemd-nspawn test containers
Date: Mon, 02 Feb 2026 15:57:14 +0000
Message-ID: <479968.rc2755055351@nixpkgs.nixlore.dev>
In-Reply-To: <479968.patch.4e91a4a0f3cf@nixpkgs.nixlore.dev>
References: <479968@nixpkgs.nixlore.dev> <479968.patch.4e91a4a0f3cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479968#discussion_r2755055351
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -90,20 +104,88 @@ pkgs.testers.runNixOSTest {
> [...]
> +- Containers allow direct bind-mounting of host device nodes, which enables
> +  testing of GPU code (CUDA), for example.
> +
> +Some advantages of virtual machines over containers are:
> +
> +- Virtual machines run a separate kernel, which allows testing kernel features
> +  (kernel modules, etc.).
> +- Virtual machines support testing graphical applications on X11.

the interactive driver seems to have been relegated to VMs in the documentation. should that be mentioned here as well?
