From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix systemd-boot assertion issue introducted in #535309
Date: Wed, 01 Jul 2026 18:58:19 +0000
Message-ID: <537505.c4859136953@nixpkgs.nixlore.dev>
In-Reply-To: <537505@nixpkgs.nixlore.dev>
References: <537505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537505#issuecomment-4859136953
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was one last use of `features` that I missed ( `rg features nixpkgs` returns a lot of noise ) but I guess few are using it because it's advertised nowhere: https://github.com/NixOS/nixpkgs/blob/b0914d832337a93b7000a5585777bab9cd89dbca/pkgs/os-specific/linux/kernel/common-config.nix#L45

Still, removing it will remove the ability to force using rust in the kernel.
