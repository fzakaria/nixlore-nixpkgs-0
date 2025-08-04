From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] force-riscv: init at 0.9.0-unstable-2023-10-17
Date: Mon, 04 Aug 2025 02:16:47 +0000
Message-ID: <429179.c3148928892@nixpkgs.nixlore.dev>
In-Reply-To: <429179@nixpkgs.nixlore.dev>
References: <429179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429179#issuecomment-3148928892
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429179`

Logs: https://github.com/Iamanaws/nixpkgs-review-gha/actions/runs/16712358668

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- force-riscv

---
### `aarch64-linux`

  :x: 1 package failed to build:

- force-riscv

---

Error logs: `aarch64-linux`

force-riscv
<pre>g++: error: unrecognized command-line option '-m64'
c++ -Wall -std=c++11 -gdwarf-3 -m64 -Werror -O2  -fvisibility=hidden -D 'ARCH_ENUM_HEADER="EnumsRISCV.h"' -Wno-error=range-loop-construct -I./inc -I../base/inc -I../3rd_party/inc -I/nix/store/hcxg05wns518lm0spvw6b5vpi1mpv08b-python3-3.13.5-env/include/python3.13 -MM -MT 'make_area/obj/VmMappingStrategy.o' ../base/src/VmMappingStrategy.cc -MF make_area/dep/VmMappingStrategy.d
g++: error: unrecognized command-line option '-m64'
c++ -Wall -std=c++11 -gdwarf-3 -m64 -Werror -O2  -fvisibility=hidden -D 'ARCH_ENUM_HEADER="EnumsRISCV.h"' -Wno-error=range-loop-construct -I./inc -I../base/inc -I../3rd_party/inc -I/nix/store/hcxg05wns518lm0spvw6b5vpi1mpv08b-python3-3.13.5-env/include/python3.13 -MM -MT 'make_area/obj/VmUtils.o' ../base/src/VmUtils.cc -MF make_area/dep/VmUtils.d
g++: error: unrecognized command-line option '-m64'
c++ -Wall -std=c++11 -gdwarf-3 -m64 -Werror -O2  -fvisibility=hidden -D 'ARCH_ENUM_HEADER="EnumsRISCV.h"' -Wno-error=range-loop-construct -I./inc -I../base/inc -I../3rd_party/inc -I/nix/store/hcxg05wns518lm0spvw6b5vpi1mpv08b-python3-3.13.5-env/include/python3.13 -MM -MT 'make_area/obj/VmasControlBlock.o' ../base/src/VmasControlBlock.cc -MF make_area/dep/VmasControlBlock.d
g++: error: unrecognized command-line option '-m64'
c++ -Wall -std=c++11 -gdwarf-3 -m64 -Werror -O2  -fvisibility=hidden -D 'ARCH_ENUM_HEADER="EnumsRISCV.h"' -Wno-error=range-loop-construct -I./inc -I../base/inc -I../3rd_party/inc -I/nix/store/hcxg05wns518lm0spvw6b5vpi1mpv08b-python3-3.13.5-env/include/python3.13 -MM -MT 'make_area/obj/XmlTreeWalker.o' ../base/src/XmlTreeWalker.cc -MF make_area/dep/XmlTreeWalker.d
c++ -Wall -std=c++11 -gdwarf-3 -m64 -Werror -O2  -fvisibility=hidden -D 'ARCH_ENUM_HEADER="EnumsRISCV.h"' -Wno-error=range-loop-construct -I./inc -I../base/inc -I../3rd_party/inc -I/nix/store/hcxg05wns518lm0spvw6b5vpi1mpv08b-python3-3.13.5-env/include/python3.13 -MM -MT 'make_area/obj/../utils/handcar/UopInterface.o' ../utils/handcar/UopInterface.cc -MF make_area/dep/../utils/handcar/UopInterface.d
g++: error: unrecognized command-line option '-m64'
g++: error: unrecognized command-line option '-m64'
g++: error: unrecognized command-line option '-m64'
g++: error: unrecognized command-line option '-m64'
make[3]: *** No rule to make target 'make_area/dep/AddressFilteringRegulatorRISCV.d', needed by 'make_area/obj/AddressFilteringRegulatorRISCV.o'.  Stop.
make[3]: Leaving directory '/build/source/riscv'
make[2]: *** [Makefile:37: all] Error 2
make[2]: Leaving directory '/build/source/riscv'
make[1]: *** [Makefile:32: riscv] Error 2
make[1]: Leaving directory '/build/source'
make: *** [Makefile:27: all] Error 2</pre>
