From: "colinxu2020" <colinxu2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Incorrect licenses
Date: Fri, 13 Nov 2026 08:31:20 +0000
Message-ID: <564638.c6848032364@nixpkgs.nixlore.dev>
In-Reply-To: <564638@nixpkgs.nixlore.dev>
References: <564638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564638#issuecomment-6848032364
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 370. desktops/pantheon/artwork/elementary-redacted-script/default.nix:elementary/fonts

Also false positive, the README says:

> "Redacted" and "Roboto Mono" is available under SIL OPEN FONT LICENSE Version 1.1 Other files are available under the license described in LICENSE.

NixOS only ships "Redacted"  files.


> 368. applications/science/chemistry/nwchem/default.nix:edoapra/plumed2


Looks like a false positive too, nwchem is Educational Community License 2.0, matches Nixpkgs.

> 363. by-name/wa/wasmtime/package.nix:bytecodealliance/wasmtime

Seems to be false positive. Upstream License is Apache 2.0 + LLVM Exceptions, but GitHub only detects Apache 2.0

> 374. by-name/im/immich/package.nix:immich-app/immich

Seems to be false positive too. Geonames are under CC BY 4.0, but GitHub only detects code license AGPL 3.0 only.

> 392. by-name/um/umami/package.nix:umami-software/umami

The similar case with 374.

> 386. by-name/mn/mnxdom/package.nix:rpatters1/mnxdom

False positive too, Nixpkgs declears MIT, upstream use MIT.

> 387. by-name/sa/saucectl/package.nix:saucelabs/saucectl

Nixpkgs and upstream all Apache 2.0.

> 401. servers/home-assistant/default.nix:AustinBrunkhorst/pysnooz

looks also incorrect. 409 and 419 is the similar case.

> 402. by-name/li/libayatana-appindicator/package.nix:AyatanaIndicators/libayatana-appindicator

Upstream have two licenses on different part of code.

> 410. development/python-modules/pytest-codspeed/default.nix:CodSpeedHQ/instrument-hooks

Detected incorrect upstream.
