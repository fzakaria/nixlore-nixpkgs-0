From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: start vconsole-setup service after local-fs.target
Date: Mon, 04 Aug 2025 11:55:03 +0000
Message-ID: <430883.c3150309907@nixpkgs.nixlore.dev>
In-Reply-To: <430883@nixpkgs.nixlore.dev>
References: <430883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430883#issuecomment-3150309907
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did reproduce it failing in the initrd with `boot.systemd.initrd.enable = true`  but setting `console.earlySetup = true;` fixed that for me. Though it still complains because it seems there is no graphical console yet when `initrd` runs. (That's a different problem though)
