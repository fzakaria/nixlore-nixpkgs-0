From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] uhd: 4.9.0.1 -> 4.10.0.0
Date: Thu, 30 Jul 2026 13:52:49 +0000
Message-ID: <547121.c5131704463@nixpkgs.nixlore.dev>
In-Reply-To: <547121@nixpkgs.nixlore.dev>
References: <547121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547121#issuecomment-5131704463
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 547121`
Commit: `27cc6b48dc98bd11a8b77621283ac995c1ae39ce`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- srsran

  :white_check_mark: 31 packages built:

- abracadabra
- cubicsdr
- dump1090-fa
- dumphfdl
- gnss-sdr
- gnuradio
- gnuradioMinimal
- gnuradioPackages.bladeRF
- gnuradioPackages.fosphor
- gnuradioPackages.gr-difi
- gnuradioPackages.lora_sdr
- gnuradioPackages.osmosdr
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- gr-dect2
- inspectrum
- python313Packages.soapysdr-with-plugins
- python314Packages.soapysdr-with-plugins
- qradiolink
- rtl_433
- sdrangel
- sdrpp
- sigdigger
- soapysdr-with-plugins
- soapyuhd
- suscan
- trunk-recorder
- uhd
- uhdMinimal
- welle-io

---
### `aarch64-linux`

  :x: 1 package failed to build:

- srsran

  :white_check_mark: 30 packages built:

- abracadabra
- cubicsdr
- dump1090-fa
- dumphfdl
- gnss-sdr
- gnuradio
- gnuradioMinimal
- gnuradioPackages.bladeRF
- gnuradioPackages.fosphor
- gnuradioPackages.gr-difi
- gnuradioPackages.lora_sdr
- gnuradioPackages.osmosdr
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- gr-dect2
- inspectrum
- python313Packages.soapysdr-with-plugins
- python314Packages.soapysdr-with-plugins
- qradiolink
- rtl_433
- sdrangel
- sdrpp
- sigdigger
- soapysdr-with-plugins
- soapyuhd
- suscan
- trunk-recorder
- uhd
- uhdMinimal

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- gnuradio
- gnuradioPackages.lora_sdr
- gnuradioPackages.osmosdr
- trunk-recorder

  :white_check_mark: 7 packages built:

- gnuradioMinimal
- gqrx (gqrx-portaudio)
- gqrx-gr-audio
- sdrangel
- soapyuhd
- uhd
- uhdMinimal

---

srsran
<pre>  +++ |+#include &lt;array&gt;
   38 |
/build/source/lib/src/phy/rf/rf_uhd_imp.cc:208:36: error: variable &#x27;std::array&lt;__complex__ float, 65536&gt; dummy_mem&#x27; has initializer but incomplete type
  208 | static std::array&lt;cf_t, 64 * 1024&gt; dummy_mem = {}; // For receiving
      |                                    ^~~~~~~~~
/build/source/lib/src/phy/rf/rf_uhd_imp.cc:208:36: note: &#x27;std::array&#x27; is defined in header &#x27;&lt;array&gt;&#x27;; this is probably fixable by adding &#x27;#include &lt;array&gt;&#x27;
make[2]: *** [lib/src/phy/rf/CMakeFiles/srsran_rf_uhd.dir/build.make:79: lib/src/phy/rf/CMakeFiles/srsran_rf_uhd.dir/rf_uhd_imp.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:6915: lib/src/phy/rf/CMakeFiles/srsran_rf_uhd.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 69%] Linking CXX executable asn1_utils_test
[ 69%] Built target asn1_utils_test
[ 69%] Linking CXX executable rlc_um_nr_pdu_test
[ 69%] Built target rlc_um_nr_pdu_test
[ 69%] Linking CXX executable rlc_um_nr_test
[ 69%] Built target rlc_um_nr_test
[ 69%] Linking CXX executable rlc_stress_test
[ 69%] Linking CXX executable rlc_am_nr_pdu_test
[ 69%] Built target rlc_stress_test
[ 69%] Built target rlc_am_nr_pdu_test
make: *** [Makefile:156: all] Error 2</pre>

---

srsran
<pre>[ 67%] Built target pdcp_nr_test_tx
[ 68%] Linking CXX executable pdcp_lte_test_rx
[ 68%] Linking CXX executable pdcp_lte_test_discard_sdu
[ 68%] Linking CXX executable pdcp_nr_test_discard_sdu
[ 68%] Built target pdcp_lte_test_rx
[ 68%] Built target pdcp_nr_test_discard_sdu
[ 68%] Built target pdcp_lte_test_discard_sdu
[ 68%] Linking CXX executable pdcp_lte_test_status_report
[ 68%] Linking CXX executable pdcp_nr_test_rx
[ 68%] Built target pdcp_lte_test_status_report
[ 68%] Built target pdcp_nr_test_rx
[ 69%] Linking CXX executable rlc_am_lte_test
[ 69%] Built target rlc_am_lte_test
[ 69%] Linking CXX executable rlc_am_nr_test
[ 69%] Built target rlc_am_nr_test
[ 69%] Linking CXX static library libsrsgnb_rrc.a
[ 69%] Built target srsgnb_rrc
[ 69%] Linking CXX static library libenb_cfg_parser.a
[ 69%] Built target enb_cfg_parser
make: *** [Makefile:156: all] Error 2</pre>
