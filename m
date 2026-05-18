From: "aostanin" <aostanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: KVMD
Date: Mon, 18 May 2026 13:23:19 +0000
Message-ID: <428203.c4478106501@nixpkgs.nixlore.dev>
In-Reply-To: <428203@nixpkgs.nixlore.dev>
References: <428203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428203#issuecomment-4478106501
X-GitHub-Login: aostanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried my hand at packaging it here: [kvmd.nix](https://github.com/aostanin/kvmd.nix)

It works on a Raspberry Pi 4 with either a HDMI-CSI bridge or a HDMI-USB dongle.
All of the features that I've tried seem to be working including mouse/keyboard input, video (including WebRTC), mass storage drive (including upload), web terminal, VNC, and IPMI.

Packaging this in nixpkgs might be difficult because some features are closely tied to the hardware and require kernel patches to function properly.
