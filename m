From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbladerf: rename from libbladeRF, enable structuredAttrs & strictDeps
Date: Sun, 05 Jul 2026 04:19:42 +0000
Message-ID: <488485.c4884809597@nixpkgs.nixlore.dev>
In-Reply-To: <488485@nixpkgs.nixlore.dev>
References: <488485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488485#issuecomment-4884809597
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 488485`
Commit: [`8905042dd37b0360101f93eece152762d4370814`](https://github.com/NixOS/nixpkgs/commit/8905042dd37b0360101f93eece152762d4370814) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8905042dd37b0360101f93eece152762d4370814..pull/488485/head))
Merge: [`05b7db8192bfa15e1595614b11c1b99829135d3e`](https://github.com/NixOS/nixpkgs/commit/05b7db8192bfa15e1595614b11c1b99829135d3e)

Triggered by @quantenzitrone (74491719)
Logs: https://github.com/quantenzitrone/nixpkgs-review-gha/actions/runs/28726442891/attempts/1

---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 29 packages built:

- abracadabra
- cubicsdr
- dump1090-fa
- dumphfdl
- gnss-sdr
- gnuradio
- gnuradioPackages.bladeRF
- gnuradioPackages.osmosdr
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- gr-dect2
- libbladerf
- openwebrx
- python313Packages.soapysdr-with-plugins
- python314Packages.soapysdr-with-plugins
- qradiolink
- rtl_433
- satdump
- sdrangel
- sdrpp
- sigdigger
- soapybladerf
- soapysdr-with-plugins
- srsran
- suscan
- trunk-recorder
- urh
- welle-io

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 28 packages built:

- abracadabra
- cubicsdr
- dump1090-fa
- dumphfdl
- gnss-sdr
- gnuradio
- gnuradioPackages.bladeRF
- gnuradioPackages.osmosdr
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- gr-dect2
- libbladerf
- openwebrx
- python313Packages.soapysdr-with-plugins
- python314Packages.soapysdr-with-plugins
- qradiolink
- rtl_433
- satdump
- sdrangel
- sdrpp
- sigdigger
- soapybladerf
- soapysdr-with-plugins
- srsran
- suscan
- trunk-recorder
- urh

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 4 packages failed to build:

- gnuradio
- gnuradioPackages.osmosdr
- sdrangel
- trunk-recorder
:white_check_mark: 15 packages built:

- cubicsdr
- dump1090-fa
- gqrx (gqrx-portaudio)
- gqrx-gr-audio
- libbladerf
- python313Packages.soapysdr-with-plugins
- python314Packages.soapysdr-with-plugins
- rtl_433
- sdrpp
- sigdigger
- soapybladerf
- soapysdr-with-plugins
- suscan
- urh
- welle-io
