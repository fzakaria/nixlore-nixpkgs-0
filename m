From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Mon, 02 Nov 2026 19:45:34 +0000
Message-ID: <547296.c6586806842@nixpkgs.nixlore.dev>
In-Reply-To: <547296@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#issuecomment-6586806842
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing locally, Amethyst seems to think it is installed via the AUR:
https://github.com/user-attachments/assets/b1ddbc6b-5240-45ec-a61a-999226ea40bb

We should probably patch that to skip the check. In theory we could check the relevant nixpkgs channel for a newer version, but it'd be hard to know whether Amethyst was installed from nixos-unstable, nixpkgs-unstable, or a stable channel.
