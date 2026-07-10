From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: migrate from gnome-keyring to oo7
Date: Fri, 10 Jul 2026 04:18:58 +0000
Message-ID: <539810.c4931944511@nixpkgs.nixlore.dev>
In-Reply-To: <539810@nixpkgs.nixlore.dev>
References: <539810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539810#issuecomment-4931944511
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@salva09 I recommend the following flow (that's how I did it):

1. Build an ISO using `nix-build ./nixos --arg configuration ./nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-cosmic.nix -A config.system.build.isoImage`.
2. Boot into it and experiment with how COSMIC behaves (what logs are in journald, etc) when you run the commands to perform your testing.
3. Reboot and verify your findings.
4. Add tests.

Thank you for working on this and all the best! :)
