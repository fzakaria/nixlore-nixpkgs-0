From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhd: 4.7.0.0 -> 4.8.0.0
Date: Tue, 22 Jul 2025 18:54:00 +0000
Message-ID: <427479.c3104365398@nixpkgs.nixlore.dev>
In-Reply-To: <427479@nixpkgs.nixlore.dev>
References: <427479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427479#issuecomment-3104365398
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427479`
Commit: `d2c072bc05842967396df8274f8c10f19ae52436`

---
### `x86_64-linux`

  :x: 29 packages failed to build:

- abracadabra
- cubicsdr
- dump1090-fa
- dumphfdl
- gnss-sdr
- gnuradio
- gnuradioPackages.bladeRF
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- openwebrx
- openwebrx.dist
- pothos
- python312Packages.soapysdr-with-plugins
- python313Packages.soapysdr-with-plugins
- qradiolink
- rtl_433
- sdrangel
- sdrpp
- sigdigger
- soapysdr-with-plugins
- soapyuhd
- srsran
- srsran.dev
- suscan
- trunk-recorder
- welle-io

  :white_check_mark: 9 packages built:

- gnuradioMinimal
- gnuradioPackages.fosphor
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- inspectrum
- uhd
- uhd.dev
- uhdMinimal
- uhdMinimal.dev

---
### `aarch64-linux`

  :x: 31 packages failed to build:

- abracadabra
- cubicsdr
- dump1090-fa
- dumphfdl
- gnss-sdr
- gnuradio
- gnuradioPackages.bladeRF
- gnuradioPackages.fosphor
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- openwebrx
- openwebrx.dist
- pothos
- python312Packages.soapysdr-with-plugins
- python313Packages.soapysdr-with-plugins
- qradiolink
- rtl_433
- sdrangel
- sdrpp
- sigdigger
- soapysdr-with-plugins
- soapyuhd
- srsran
- srsran.dev
- suscan
- trunk-recorder

  :white_check_mark: 6 packages built:

- gnuradioMinimal
- inspectrum
- uhd
- uhd.dev
- uhdMinimal
- uhdMinimal.dev

---

Error logs: `x86_64-linux`

soapyuhd
<pre>                 from /build/source/UHDSoapyDevice.cpp:18:
/nix/store/p5zlafzrjs5h9x2smclxgnw4lm8phk8a-uhd-4.8.0.0-dev/include/uhd/stream.hpp:266:18: note:     'virtual void uhd::rx_streamer::post_input_action(const std::shared_ptr<uhd::rfnoc::action_info>&, size_t)'
  266 |     virtual void post_input_action(
      |                  ^~~~~~~~~~~~~~~~~
/build/source/UHDSoapyDevice.cpp: In member function 'virtual uhd::tx_streamer::sptr UHDSoapyDevice::get_tx_stream(const uhd::stream_args_t&)':
/build/source/UHDSoapyDevice.cpp:864:69: error: invalid new-expression of abstract class type 'UHDSoapyTxStream'
  864 |     uhd::tx_streamer::sptr stream(new UHDSoapyTxStream(_device, args));
      |                                                                     ^
/build/source/UHDSoapyDevice.cpp:733:7: note:   because the following virtual functions are pure within 'UHDSoapyTxStream':
  733 | class UHDSoapyTxStream : public uhd::tx_streamer
      |       ^~~~~~~~~~~~~~~~
/nix/store/p5zlafzrjs5h9x2smclxgnw4lm8phk8a-uhd-4.8.0.0-dev/include/uhd/stream.hpp:338:18: note:     'virtual void uhd::tx_streamer::post_output_action(const std::shared_ptr<uhd::rfnoc::action_info>&, size_t)'
  338 |     virtual void post_output_action(
      |                  ^~~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/soapySupport.dir/build.make:79: CMakeFiles/soapySupport.dir/UHDSoapyDevice.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:122: CMakeFiles/soapySupport.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 80%] Linking CXX shared module libuhdSupport.so
[ 80%] Built target uhdSupport
make: *** [Makefile:146: all] Error 2</pre>

---

Error logs: `aarch64-linux`

soapyuhd
<pre>                 from /build/source/UHDSoapyDevice.cpp:18:
/nix/store/dkz7v8z1dfgbx4sb9nd404lncv1m5s96-uhd-4.8.0.0-dev/include/uhd/stream.hpp:266:18: note:     'virtual void uhd::rx_streamer::post_input_action(const std::shared_ptr<uhd::rfnoc::action_info>&, size_t)'
  266 |     virtual void post_input_action(
      |                  ^~~~~~~~~~~~~~~~~
/build/source/UHDSoapyDevice.cpp: In member function 'virtual uhd::tx_streamer::sptr UHDSoapyDevice::get_tx_stream(const uhd::stream_args_t&)':
/build/source/UHDSoapyDevice.cpp:864:69: error: invalid new-expression of abstract class type 'UHDSoapyTxStream'
  864 |     uhd::tx_streamer::sptr stream(new UHDSoapyTxStream(_device, args));
      |                                                                     ^
/build/source/UHDSoapyDevice.cpp:733:7: note:   because the following virtual functions are pure within 'UHDSoapyTxStream':
  733 | class UHDSoapyTxStream : public uhd::tx_streamer
      |       ^~~~~~~~~~~~~~~~
/nix/store/dkz7v8z1dfgbx4sb9nd404lncv1m5s96-uhd-4.8.0.0-dev/include/uhd/stream.hpp:338:18: note:     'virtual void uhd::tx_streamer::post_output_action(const std::shared_ptr<uhd::rfnoc::action_info>&, size_t)'
  338 |     virtual void post_output_action(
      |                  ^~~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/soapySupport.dir/build.make:79: CMakeFiles/soapySupport.dir/UHDSoapyDevice.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:122: CMakeFiles/soapySupport.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 80%] Linking CXX shared module libuhdSupport.so
[ 80%] Built target uhdSupport
make: *** [Makefile:146: all] Error 2</pre>
