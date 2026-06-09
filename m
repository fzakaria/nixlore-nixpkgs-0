From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Proxmox-LXC container fails to activate
Date: Tue, 09 Jun 2026 11:29:08 +0000
Message-ID: <529888.c4659273098@nixpkgs.nixlore.dev>
In-Reply-To: <529888@nixpkgs.nixlore.dev>
References: <529888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529888#issuecomment-4659273098
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Activation happens in the initrd now instead of after the initrd. I assume this breaks things as containers do not have an initrd.

iirc nixos-init can fix this? cc @nikstur
