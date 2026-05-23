From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpir: change src location to GitHub
Date: Sat, 23 May 2026 20:11:03 +0000
Message-ID: <523039.c4526415027@nixpkgs.nixlore.dev>
In-Reply-To: <523039@nixpkgs.nixlore.dev>
References: <523039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523039#issuecomment-4526415027
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523039`
Commit: `b8e272c896f9bc197c34b569bf37dda0c80d30ef`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- gnuradioPackages.fosphor
- sage
- sageWithDoc

  :white_check_mark: 24 packages built:

- alkimia
- gfan
- gnss-sdr
- gnuradio
- gnuradio.man
- gnuradioMinimal
- gnuradioMinimal.man
- gnuradioPackages.bladeRF
- gnuradioPackages.gr-difi
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- inspectrum
- kmymoney
- macaulay2
- mpir
- polymake
- qradiolink
- singular
- trunk-recorder

---

Error logs: `x86_64-linux`

gnuradioPackages.fosphor
<pre>Call Stack (most recent call first):
  /nix/store/282lgz6vyir33fc7q5s1h4v12v7aysa4-gnuradio-3.10.12.0/lib/cmake/gnuradio/GnuradioConfig.cmake:37 (include)
  CMakeLists.txt:34 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found PythonLibs: /nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/libpython3.13.so (found suitable exact version &quot;3.13.13&quot;)
-- Could NOT find Git (missing: GIT_EXECUTABLE)
CMake Warning (dev) at CMakeLists.txt:94 (find_package):
  Policy CMP0167 is not set: The FindBoost module is removed.  Run &quot;cmake
  --help-policy CMP0167&quot; for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

This warning is for project developers.  Use -Wno-dev to suppress it.

-- Could NOT find Boost: missing: system (found /nix/store/7p0nrcgqa1qfgznany6indj0xlcrs375-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake (found suitable version &quot;1.89.0&quot;, minimum required is &quot;1.65&quot;))
CMake Error at CMakeLists.txt:97 (message):
  Boost required to compile gr-fosphor

-- Configuring incomplete, errors occurred!</pre>
