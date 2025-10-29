From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Wed, 29 Oct 2025 17:58:32 +0000
Message-ID: <449939.c3462890672@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3462890672
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lemm1 oh, this is great! It doesn't rule out firmware issues yet, but it definitely reduces the chances.

Could you run 2 different tests on your system? The first would be temporarily disabling the tpm in your bios. The second would be switching to a different boot-loader, for example grub, details can be found [here](https://wiki.nixos.org/wiki/Bootloader) - if it's not too much to ask for.
