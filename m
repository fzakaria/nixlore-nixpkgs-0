From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libseccomp: 2.6.1 -> 2.6.2
Date: Tue, 24 Nov 2026 02:04:35 +0000
Message-ID: <592263.r6032538287@nixpkgs.nixlore.dev>
In-Reply-To: <592263@nixpkgs.nixlore.dev>
References: <592263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592263#pullrequestreview-6032538287
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

far from a seccomp expert, but we read through the diff and see nothing that looks likely to cause api breakage or anything of the sort. built `libseccomp` and `libseccomp.tests` on {x86_64,aarch64}-linux, and several high-profile dependents (`swtpm`, `systemd`, `virtiofsd`, `chrony`, `lxc`, `runc`, `podman`, `tor`, `libglycin`, `glycin-loaders`, `flatpak`, `qemu`) on x86_64-linux.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
