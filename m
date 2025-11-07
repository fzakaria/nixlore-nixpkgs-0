From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] [Backport release-25.05] dbip-{asn,city,country}-lite: 2025-05 -> 2025-11
Date: Fri, 07 Nov 2025 22:11:51 +0000
Message-ID: <459581.c3505190095@nixpkgs.nixlore.dev>
In-Reply-To: <459581@nixpkgs.nixlore.dev>
References: <459581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459581#issuecomment-3505190095
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459581`

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/19182118900

---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- amnezia-vpn
- clash-verge-rev
- dbip-asn-lite
- dbip-city-lite
- dbip-country-lite
- i2p
- nekoray
- nezha
- qv2ray
- sing-geoip
- v2ray
- v2ray-geoip
- v2raya
- xray

---
### `aarch64-linux`

  :white_check_mark: 14 packages built:

- amnezia-vpn
- clash-verge-rev
- dbip-asn-lite
- dbip-city-lite
- dbip-country-lite
- i2p
- nekoray
- nezha
- qv2ray
- sing-geoip
- v2ray
- v2ray-geoip
- v2raya
- xray

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- amnezia-vpn

  :white_check_mark: 8 packages built:

- dbip-asn-lite
- dbip-city-lite
- dbip-country-lite
- nezha
- sing-geoip
- v2ray
- v2ray-geoip
- xray

---

Error logs: `x86_64-darwin`

amnezia-vpn
<pre>ld: warning: object file (/nix/build/nix-17020-2897716764/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-der_rsa_key.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
ld: warning: object file (/nix/build/nix-17020-2897716764/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-der_wrap_gen.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
ld: warning: object file (/nix/build/nix-17020-2897716764/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-provider_ctx.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
ld: warning: object file (/nix/build/nix-17020-2897716764/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-provider_err.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
ld: warning: object file (/nix/build/nix-17020-2897716764/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-ciphercommon.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
ld: warning: object file (/nix/build/nix-17020-2897716764/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-ciphercommon_block.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
ld: warning: object file (/nix/build/nix-17020-2897716764/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-ciphercommon_ccm.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
ld: warning: object file (/nix/build/nix-17020-2897716764/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-ciphercommon_ccm_hw.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
ld: warning: object file (/nix/build/nix-17020-2897716764/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-ciphercommon_gcm.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
ld: warning: object file (/nix/build/nix-17020-2897716764/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-ciphercommon_gcm_hw.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
ld: warning: object file (/nix/build/nix-17020-2897716764/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-ciphercommon_hw.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
ld: warning: object file (/nix/build/nix-17020-2897716764/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-digestcommon.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
ld: warning: object file (/nix/build/nix-17020-2897716764/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-tls_pad.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
[100%] Built target AmneziaVPN
buildPhase completed in 9 minutes 5 seconds
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install: cannot stat &#x27;client/AmneziaVPN&#x27;: No such file or directory</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- amnezia-vpn

  :white_check_mark: 8 packages built:

- dbip-asn-lite
- dbip-city-lite
- dbip-country-lite
- nezha
- sing-geoip
- v2ray
- v2ray-geoip
- xray

---

Error logs: `aarch64-darwin`

amnezia-vpn
<pre>      QtPrivate::QDebugStreamOperatorForType&lt;NetworkWatcherImpl::TransportType, true&gt;::debugStream(QtPrivate::QMetaTypeInterface const*, QDebug&amp;, void const*) in mocs_compilation.cpp.o
      QMetaTypeIdQObject&lt;NetworkWatcherImpl::TransportType, 16&gt;::qt_metatype_id() in mocs_compilation.cpp.o
      ...
  &quot;_qt_version_tag_6_9&quot;, referenced from:
      _qt_version_tag_6_9_use in mocs_compilation.cpp.o
      _qt_version_tag_6_9_use in utilities.cpp.o
      _qt_version_tag_6_9_use in networkUtilities.cpp.o
      _qt_version_tag_6_9_use in ipcserver.cpp.o
      _qt_version_tag_6_9_use in ipcserverprocess.cpp.o
      _qt_version_tag_6_9_use in ipctun2socksprocess.cpp.o
      _qt_version_tag_6_9_use in localserver.cpp.o
      ...
     (maybe you meant: _qt_version_tag_6_9_use)
ld: symbol(s) not found for architecture x86_64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [service/server/CMakeFiles/AmneziaVPN-service.dir/build.make:823: service/server/AmneziaVPN-service] Error 1
make[1]: *** [CMakeFiles/Makefile2:619: service/server/CMakeFiles/AmneziaVPN-service.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 44%] Built target AmneziaVPN_autogen
make: *** [Makefile:136: all] Error 2</pre>
