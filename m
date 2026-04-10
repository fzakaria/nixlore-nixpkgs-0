From: "Electrostasy" <Electrostasy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zswap: init module
Date: Fri, 10 Apr 2026 17:35:45 +0000
Message-ID: <470366.c4225593994@nixpkgs.nixlore.dev>
In-Reply-To: <470366@nixpkgs.nixlore.dev>
References: <470366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470366#issuecomment-4225593994
X-GitHub-Login: Electrostasy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the `swapDevices` assertion fails for systems relying on GPT partition auto discovery (systemd-gpt-auto-generator) with `boot.initrd.systemd.enable = true` and `boot.initrd.systemd.root = "gpt-auto"` set. I use it for automatically discovering my swap partition.
