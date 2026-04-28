From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: add release notes for 26.05
Date: Tue, 28 Apr 2026 10:09:13 +0000
Message-ID: <513051.rc3153204060@nixpkgs.nixlore.dev>
In-Reply-To: <513051.rc3146373786@nixpkgs.nixlore.dev>
References: <513051@nixpkgs.nixlore.dev> <513051.rc3146373786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513051#discussion_r3153204060
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -51,6 +51,13 @@
> [...]
>  
> +- The NixOS integration test driver now supports `systemd-nspawn` containers as an alternative backend to QEMU virtual machines ([#470248](https://github.com/NixOS/nixpkgs/pull/470248), [#478109](https://github.com/NixOS/nixpkgs/pull/478109), [#479968](https://github.com/NixOS/nixpkgs/pull/479968)).
> +  Most NixOS integration tests do not require a full VM, and switching them to containers can considerably reduce test time and resource usage.
> +  Container-based tests also run fine on Nix builders that are themselves VMs without KVM, and because containers can bind-mount host device nodes, they make it possible to exercise GPU/CUDA workloads from within NixOS integration tests.
> +  See [the NixOS manual section on writing tests](https://nixos.org/manual/nixos/stable/#sec-writing-nixos-tests) for details on how to opt in and on the limitations of the container backend.
> +
> +  This was implemented, and upstreamed by Jacek Galowicz ([@tfc](https://github.com/tfc)), Kierán Meinhardt ([@kmein](https://github.com/kmein)), and Jeremy Fleischman ([@jfly](https://github.com/jfly)) with prior art from the [clan.lol](https://clan.lol) project.
> +

We generally don't mention anything about who implemented something in our changelogs, as that would increase the length of our already very long changelog by a lot if we do that for every change.

Also from what I can tell that was the only time in the whole nixpkgs changelog that someone was mentioned by name. So I think it is more likely that it just went unnoticed at the time.
