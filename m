From: "bcyran" <bcyran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cockpit-{files,machines,podman}: init packages
Date: Fri, 27 Feb 2026 20:53:49 +0000
Message-ID: <447043.c3975043984@nixpkgs.nixlore.dev>
In-Reply-To: <447043@nixpkgs.nixlore.dev>
References: <447043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447043#issuecomment-3975043984
X-GitHub-Login: bcyran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, after enabling `libvirtd` and `libvirtd.dbus` the plugin appears in the UI. However, upon entering, it displays an error message along the lines of "virtualization service (libvirt) is not active" (translated so might not be verbatim). I can see that `libvirtd.service` is running. Any more tips?
