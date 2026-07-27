From: "naif-alsaleh" <naif-alsaleh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11 595.71.05 on release-26.05 ships an empty nvidia-dbus.conf, breaking dbus-broker (unbootable)
Date: Mon, 27 Jul 2026 17:51:28 +0000
Message-ID: <545966.c5094836492@nixpkgs.nixlore.dev>
In-Reply-To: <545966@nixpkgs.nixlore.dev>
References: <545966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545966#issuecomment-5094836492
X-GitHub-Login: naif-alsaleh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have ran ` sudo nix --store local store repair /nix/store/wlfmcl2p1ky39plx7xba4azgn0y74mi0-nvidia-x11-595.71.05-bin` and the dconf file has been corrected.

A clean rebuild of the exact derivation is valid and the cuda cache serves the correct file; @Kiskae was right, this was local store corruption on my end.

Thanks for you time and efforts. Closing
