From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add `shell_interact()` support for nspawn containers
Date: Mon, 22 Jun 2026 16:50:06 +0000
Message-ID: <512771.rc3453988269@nixpkgs.nixlore.dev>
In-Reply-To: <512771.patch.638e38563fee@nixpkgs.nixlore.dev>
References: <512771@nixpkgs.nixlore.dev> <512771.patch.638e38563fee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512771#discussion_r3453988269
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
> @@ -74,6 +77,37 @@ using:
> [...]
> +| `send_key()` / `send_chars()` | yes | no |
> +| `console_interact()` | yes | no |
> +| `forward_port()` | yes | no |
> +| SSH backdoor | yes | yes (via `systemd-ssh-proxy`) |
> +
> +Graphical display features (`screenshot`, OCR, keyboard input) rely on
> +QEMU's monitor protocol and are not available for containers.
> +

This duplicates some of `nixos/doc/manual/development/writing-nixos-tests.section.md` (the section comparing VMs vs. containers) and [the docs on available methods for machine objects](https://nixos.org/manual/nixos/stable/#ssec-machine-objects).
