From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rtl-sdr-*: add dev output
Date: Thu, 28 Aug 2025 17:02:45 +0000
Message-ID: <437733.c3234269826@nixpkgs.nixlore.dev>
In-Reply-To: <437733@nixpkgs.nixlore.dev>
References: <437733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437733#issuecomment-3234269826
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review has an error at end with `/nix/store/8b2yfp16zbvry0732bfqdk556y50yp6m-check-pkg-config-rtl-sdr-blog: line 1: librtlsdr: command not found`:

```
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/437733
--------- Report for 'x86_64-linux' ---------
2 packages failed to build:
urh urh.dist

49 packages built:
abracadabra cubicsdr dabtools dump1090-fa dumphfdl gnss-sdr gnuradio gnuradioPackages.bladeRF gnuradioPackages.osmosdr gnuradioPackages.osmosdr.dev gqrx gqrx-gr-audio gqrx-portaudio guglielmo kalibrate-rtl nrsc5 openwebrx openwebrx.dist pothos python312Packages.pyrtlsdr python312Packages.pyrtlsdr.dist python312Packages.soapysdr-with-plugins python313Packages.pyrtlsdr python313Packages.pyrtlsdr.dist python313Packages.soapysdr-with-plugins qradiolink readsb rng-tools rtl-ais rtl-sdr rtl-sdr-librtlsdr rtl-sdr-librtlsdr.dev rtl-sdr-osmocom rtl-sdr-osmocom.dev rtl-sdr.dev rtl_433 satdump sdrangel sdrpp sigdigger soapyrtlsdr soapysdr-with-plugins srsran srsran.dev suscan svxlink tests.pkg-config.defaultPkgConfigPackages.librtlsdr trunk-recorder welle-io

Logs can be found under:
/home/bf/.cache/nixpkgs-review/pr-437733-1/logs


$ /run/current-system/sw/bin/nom-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/bf/.cache/nixpkgs-review/pr-437733-1/nixpkgs --argstr nixpkgs-config-path /tmp/tmp0fklmzpp.nix --argstr attrs-path /home/bf/.cache/nixpkgs-review/pr-437733-1/attrs.nix --nix-path 'nixpkgs=/home/bf/.cache/nixpkgs-review/pr-437733-1/nixpkgs nixpkgs-overlays=/tmp/tmposwyem_p' /nix/store/mczvfw1ybbzkl9jx08w9c680zf3ql8c4-nixpkgs-review-3.4.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix
/nix/store/8b2yfp16zbvry0732bfqdk556y50yp6m-check-pkg-config-rtl-sdr-blog: line 1: librtlsdr: command not found

$ git worktree remove -f /home/bf/.cache/nixpkgs-review/pr-437733-1/nixpkgs
```
