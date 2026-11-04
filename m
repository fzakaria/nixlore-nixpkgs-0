From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaylink: migrate to by-name
Date: Wed, 04 Nov 2026 13:27:30 +0000
Message-ID: <582506.c6631865362@nixpkgs.nixlore.dev>
In-Reply-To: <582506@nixpkgs.nixlore.dev>
References: <582506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582506#issuecomment-6631865362
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken the nixos displaylink module. It still passes `evdi` to the override [here](https://github.com/NixOS/nixpkgs/blob/92e1d194864b9b7c1efb0a57c11350f1265dd1aa/nixos/modules/hardware/video/displaylink.nix#L13-L15). This should probably be replaced by `linuxPackages = config.boot.kernelPackages;`?
