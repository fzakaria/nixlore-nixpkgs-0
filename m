From: "njdom24" <njdom24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sunshine: bugs and settings limitations
Date: Tue, 23 Dec 2025 18:29:06 +0000
Message-ID: <433058.c3687565598@nixpkgs.nixlore.dev>
In-Reply-To: <433058@nixpkgs.nixlore.dev>
References: <433058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433058#issuecomment-3687565598
X-GitHub-Login: njdom24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Remove the `capSysAdmin` attr as well. I can't find any value demonstrated by enabling it

It's required for the `kms` capture method, which should currently be necessary for HDR or non-wlroots / Hyprland Wayland streaming.
