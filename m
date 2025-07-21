From: "zarko-a" <zarko-a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation/qemu-vm: virtualisation.tpm does not exist
Date: Mon, 21 Jul 2025 13:22:09 +0000
Message-ID: <425910.c3096775327@nixpkgs.nixlore.dev>
In-Reply-To: <425910@nixpkgs.nixlore.dev>
References: <425910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425910#issuecomment-3096775327
X-GitHub-Login: zarko-a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This appears to work, though I had originally tried this but was met with issues, but I suppose this takes into effect after a reboot? Not entirely sure, but this works.

I face the same issue a few days ago. You just need to restart libvirtd service after enabling this option.
