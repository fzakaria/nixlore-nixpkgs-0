From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/run0: `enable = false` doesn't disable run0
Date: Fri, 17 Jul 2026 23:09:48 +0000
Message-ID: <543081.c5008386399@nixpkgs.nixlore.dev>
In-Reply-To: <543081@nixpkgs.nixlore.dev>
References: <543081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543081#issuecomment-5008386399
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `run0` binary is part of the systemd package (see the list of binaries provided https://search.nixos.org/packages?channel=unstable&query=systemd#show=systemd ), so if you have the appropriate polkit rules for privilege escalation it will still function. The toggle only disables the rules that would be installed by the module.
