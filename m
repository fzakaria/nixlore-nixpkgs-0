From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/systemd: add many Varlink APIs since v260
Date: Mon, 22 Jun 2026 12:24:28 +0000
Message-ID: <533730.c4768244865@nixpkgs.nixlore.dev>
In-Reply-To: <533730@nixpkgs.nixlore.dev>
References: <533730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533730#issuecomment-4768244865
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Are you thinking in the initramfs or in the stage 2? systemd-mute-console@.service do work: varlinkctl get-interfaces will talk to the Varlink socket of systemd-mute-console@.service. It can only reply if systemd-mute-console exec successfully.

I just realized that we patch systemd to look in `$out/bin` for these paths. nvm. You're right that it works
