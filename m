From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Sat, 11 Oct 2025 19:41:04 +0000
Message-ID: <449939.c3393617215@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3393617215
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the only common factors so far are kernel 6.17 and systemd-boot. 

I'm using an unencrypted efi-partition (`/boot`) and a luks-encrypted btrfs-partiton (`/`, `/nix/store`). No impermanence or zfs.  

You also don't get any stage 1 output after selecting the generation? Just an empty screen?
