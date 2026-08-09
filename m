From: "dharsanb" <dharsanb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Erase disk and install keeps the old boot order with the old OS in the menu
Date: Sun, 09 Aug 2026 13:05:51 +0000
Message-ID: <550779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550779
X-GitHub-Login: dharsanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Summary
I'm not very knowledgeable in the GRUB / bootloader space so please spare me. When I try to install NixOS from USB stick on my laptop, I give erase disk and install. There was Ubuntu installed previously. When it boots, I still get Ubuntu in the menu. I manually go into boot settings and remove old Ubuntu boot option. I keep the Linux boot option and it boots correctly into NixOS. When I install Ubuntu after this with erase disk and install, it clears everything off and there's no record of NixOS. So there's something that's not setup when NixOS is installed but since my knowledge is limited, I can help if asked for additional details. Might be related to https://github.com/NixOS/nixpkgs/issues/541302

---
GitHub: https://github.com/NixOS/nixpkgs/issues/550779
