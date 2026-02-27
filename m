From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cockpit-{files,machines,podman}: init packages
Date: Fri, 27 Feb 2026 21:40:46 +0000
Message-ID: <447043.c3975221462@nixpkgs.nixlore.dev>
In-Reply-To: <447043@nixpkgs.nixlore.dev>
References: <447043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447043#issuecomment-3975221462
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, after enabling `libvirtd` and `libvirtd.dbus` the plugin appears in the UI. However, upon entering, it displays an error message along the lines of "virtualization service (libvirt) is not active" (translated so might not be verbatim). I can see that `libvirtd.service` is running. Any more tips?

Hmm are there any messages in the system log when this happens? And do you have "administrative access" enabled or not?
