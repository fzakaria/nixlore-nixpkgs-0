From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11 595.71.05 on release-26.05 ships an empty nvidia-dbus.conf, breaking dbus-broker (unbootable)
Date: Sun, 26 Jul 2026 15:21:45 +0000
Message-ID: <545966.c5084108876@nixpkgs.nixlore.dev>
In-Reply-To: <545966@nixpkgs.nixlore.dev>
References: <545966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545966#issuecomment-5084108876
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I run `nix build --no-link --print-out-paths 'github:NixOS/nixpkgs/release-26.05#linuxPackages.nvidiaPackages.production.bin'`  I can't reproduce the issue you're describing.

It produces the output path `/nix/store/wlfmcl2p1ky39plx7xba4azgn0y74mi0-nvidia-x11-595.71.05-bin` and the dbus config has the expected output.

You reference this is revision `b1c96f0e36847458605a0d8d4f6748771e758543` of nixpkgs.

Please try building with the `--rebuild` flag to see if the problem persists with a clean build.
