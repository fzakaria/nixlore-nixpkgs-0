From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11 595.71.05 on release-26.05 ships an empty nvidia-dbus.conf, breaking dbus-broker (unbootable)
Date: Sun, 26 Jul 2026 15:51:53 +0000
Message-ID: <545966.c5084221105@nixpkgs.nixlore.dev>
In-Reply-To: <545966@nixpkgs.nixlore.dev>
References: <545966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545966#issuecomment-5084221105
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My build host has 20 cores.

To verify we're building the same thing, `nix eval 'github:NixOS/nixpkgs/release-26.05#linuxPackages.nvidiaPackages.production.bin'` results in `«derivation /nix/store/k9bcmgjwcbkcxv34jdw8df2q1dkal2dg-nvidia-x11-595.71.05.drv»`
