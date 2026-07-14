From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: cursor theme is not passed through to steam
Date: Tue, 14 Jul 2026 07:39:21 +0000
Message-ID: <437281.c4966554612@nixpkgs.nixlore.dev>
In-Reply-To: <437281@nixpkgs.nixlore.dev>
References: <437281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437281#issuecomment-4966554612
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you'll want something like this, I've just confirmed that `everforest-cursors` works fine for me. So I suspect that probably the files are in place, you might've been looking at a slightly wrong folder at one point.

https://github.com/user-attachments/assets/84b839c2-1735-4506-bdc9-3e1fc44db37d

try using gsettings to set your cursor theme I guess? I can boot up hyprland, but this is more about gtk themeing than it is about hyprland really, so 🤷
