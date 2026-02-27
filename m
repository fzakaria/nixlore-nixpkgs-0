From: "bcyran" <bcyran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cockpit-{files,machines,podman}: init packages
Date: Fri, 27 Feb 2026 20:14:18 +0000
Message-ID: <447043.c3974888678@nixpkgs.nixlore.dev>
In-Reply-To: <447043@nixpkgs.nixlore.dev>
References: <447043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447043#issuecomment-3974888678
X-GitHub-Login: bcyran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @andre4ik3, thanks for your work on this.

Can I ask how to use `cockpit-machines`? I added it to `services.cockpit.plugins` and it doesn't appear in the UI. `cockpit-podman` and `cockpit-files` work correctly. I also played with adding `libvirtd`, `virt-manager`, `libvirtd-dbus` to `environment.systemPacakges` but it doesn't seem to help. What am I missing?
