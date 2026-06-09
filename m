From: "dtki7" <dtki7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spice-vdagent: Fails to start on QEMU/KVM guest (GNOME)
Date: Tue, 09 Jun 2026 10:23:06 +0000
Message-ID: <481078.c4658809154@nixpkgs.nixlore.dev>
In-Reply-To: <481078@nixpkgs.nixlore.dev>
References: <481078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481078#issuecomment-4658809154
X-GitHub-Login: dtki7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, even when manually calling spice-vdagent, it seems to require Virtio GPU, QXL doesn't work for me.
(hint taken from https://github.com/NixOS/nixpkgs/issues/239490#issuecomment-2123656098)
