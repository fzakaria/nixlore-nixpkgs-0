From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nordvpn fix nix update, 5.2.0 -> 5.3.0
Date: Sat, 05 Sep 2026 06:42:25 +0000
Message-ID: <549793.c5550046755@nixpkgs.nixlore.dev>
In-Reply-To: <549793@nixpkgs.nixlore.dev>
References: <549793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549793#issuecomment-5550046755
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/user-attachments/assets/0ce60b56-833a-4ce6-afab-c68eb4cf44dc

Follow-up VM test on x86_64-linux (host: NixOS 26.05 + KDE Plasma, not switched).

nixos-rebuild build-vm against this PR’s nixpkgs.
VM: SDDM + Plasma 6, services.nordvpn.enable, user in group nordvpn.

Results:
- nordvpn version → NordVPN Version 5.3.0
- systemctl is-active nordvpnd → active
- nordvpn-gui opens (login / create-account screen)

Did not log in or run connect/disconnect/pause (no Nord account in the VM).
Host generation still on 5.2.0.
