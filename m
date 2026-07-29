From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {python3Packages.,}soapysdr: 0.8.1-unstable-2025-10-05-03 -> 0.8.1-unstable-2026-01-02
Date: Wed, 29 Jul 2026 08:27:59 +0000
Message-ID: <546964.c5115060081@nixpkgs.nixlore.dev>
In-Reply-To: <546964@nixpkgs.nixlore.dev>
References: <546964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546964#issuecomment-5115060081
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 546964`
Commit: [`d49165d3b1f25bd9b0b95d320b5f8e58d08b4d87`](https://github.com/NixOS/nixpkgs/commit/d49165d3b1f25bd9b0b95d320b5f8e58d08b4d87) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d49165d3b1f25bd9b0b95d320b5f8e58d08b4d87..pull/546964/head))
Merge: [`3b5967567e2c75c168d43ae985ae901e21242880`](https://github.com/NixOS/nixpkgs/commit/3b5967567e2c75c168d43ae985ae901e21242880)

Logs: https://github.com/ryand56/nixpkgs-review-gha/actions/runs/30423882401

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 15 packages failed to build:

- gnss-sdr
- gnuradio
- gnuradio.man
- gnuradioPackages.bladeRF
- gnuradioPackages.fosphor
- gnuradioPackages.gr-difi
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gr-dect2
- openwebrx
- openwebrx.dist
- qradiolink
- trunk-recorder

  :white_check_mark: 45 packages built:

- abracadabra
- cubicsdr
- dump1090-fa
- dumphfdl
- dumpvdl2
- fm-tune
- gnuradioMinimal
- gnuradioMinimal.man
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- indi-3rdparty.indi-limesdr
- indi-full
- indi-full-nonfree
- inspectrum
- kstars
- limesuite
- limesuiteWithGui
- python313Packages.soapysdr
- python313Packages.soapysdr-with-plugins
- python314Packages.soapysdr
- python314Packages.soapysdr-with-plugins
- rtl_433
- sdr-j-fm
- sdrangel
- sdrpp
- sigdigger
- soapyairspy
- soapyaudio
- soapybladerf
- soapyhackrf
- soapyplutosdr
- soapyremote
- soapyrtlsdr
- soapysdr
- soapysdr-with-plugins
- soapysdrplay
- soapyuhd
- srsran
- srsran.dev
- suscan
- tests.pkg-config.defaultPkgConfigPackages.SoapySDR
- urh
- urh.dist
- welle-io

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 2 packages failed to build:

- openwebrx
- openwebrx.dist

  :white_check_mark: 57 packages built:

- abracadabra
- cubicsdr
- dump1090-fa
- dumphfdl
- dumpvdl2
- fm-tune
- gnss-sdr
- gnuradio
- gnuradio.man
- gnuradioMinimal
- gnuradioMinimal.man
- gnuradioPackages.bladeRF
- gnuradioPackages.fosphor
- gnuradioPackages.gr-difi
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- gr-dect2
- indi-3rdparty.indi-limesdr
- indi-full
- indi-full-nonfree
- inspectrum
- kstars
- limesuite
- limesuiteWithGui
- python313Packages.soapysdr
- python313Packages.soapysdr-with-plugins
- python314Packages.soapysdr
- python314Packages.soapysdr-with-plugins
- qradiolink
- rtl_433
- sdr-j-fm
- sdrangel
- sdrpp
- sigdigger
- soapyairspy
- soapyaudio
- soapybladerf
- soapyhackrf
- soapyplutosdr
- soapyremote
- soapyrtlsdr
- soapysdr
- soapysdr-with-plugins
- soapysdrplay
- soapyuhd
- srsran
- srsran.dev
- suscan
- tests.pkg-config.defaultPkgConfigPackages.SoapySDR
- trunk-recorder
- urh
- urh.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 7 packages failed to build:

- gnuradio
- gnuradio.man
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- trunk-recorder

  :white_check_mark: 33 packages built:

- cubicsdr
- dump1090-fa
- dumpvdl2
- fm-tune
- gnuradioMinimal
- gnuradioMinimal.man
- gqrx (gqrx-portaudio)
- gqrx-gr-audio
- limesuite
- python313Packages.soapysdr
- python313Packages.soapysdr-with-plugins
- python314Packages.soapysdr
- python314Packages.soapysdr-with-plugins
- rtl_433
- sdrangel
- sdrpp
- sigdigger
- soapyairspy
- soapyaudio
- soapybladerf
- soapyhackrf
- soapyplutosdr
- soapyremote
- soapyrtlsdr
- soapysdr
- soapysdr-with-plugins
- soapysdrplay
- soapyuhd
- suscan
- tests.pkg-config.defaultPkgConfigPackages.SoapySDR
- urh
- urh.dist
- welle-io
