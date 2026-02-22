From: "DemiMarie" <DemiMarie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Sun, 22 Feb 2026 14:21:48 +0000
Message-ID: <488508.rc2837917283@nixpkgs.nixlore.dev>
In-Reply-To: <488508.patch.b5611f96b6e1@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.patch.b5611f96b6e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2837917283
X-GitHub-Login: DemiMarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0001-Start-device-units-for-uninitialised-encrypted-devic.patch b/pkgs/os-specific/linux/systemd/0001-Start-device-units-for-uninitialised-encrypted-devic.patch

I thinkj this is likely to break encrypted swap support, but this can be worked around in a separate udev rule without having to patch systemd itself.
