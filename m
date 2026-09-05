From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prl-tools: Fails to start processes, including clipboard sync
Date: Sat, 05 Sep 2026 16:08:24 +0000
Message-ID: <556291.c5553064886@nixpkgs.nixlore.dev>
In-Reply-To: <556291@nixpkgs.nixlore.dev>
References: <556291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556291#issuecomment-5553064886
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @blackxored, can you check the output of `systemctl --user status prlcc.service` under your system?

The current nixos module runs the prlcc.service under current user: https://github.com/NixOS/nixpkgs/blob/a5cc6f2c37bf518436dc8d1c288ccd0c43c2f4c4/nixos/modules/virtualisation/parallels-guest.nix#L86-L94

In my local vm the related process are started by prlcc.service correctly:

https://github.com/user-attachments/assets/ff4f223f-cb73-47e2-8203-3d83ba699a76
