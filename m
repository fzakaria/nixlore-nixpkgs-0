From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: fix awg connection
Date: Fri, 19 Sep 2025 12:17:22 +0000
Message-ID: <444248.c3311975112@nixpkgs.nixlore.dev>
In-Reply-To: <444248@nixpkgs.nixlore.dev>
References: <444248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444248#issuecomment-3311975112
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444248`
Commit: [`d8f8ae85259462a5773fcec24498d1804fce80c6`](https://github.com/NixOS/nixpkgs/commit/d8f8ae85259462a5773fcec24498d1804fce80c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d8f8ae85259462a5773fcec24498d1804fce80c6..pull/444248/head))
Merge: [`56dc21b378045d916eb5c77139da8e9be296c6e3`](https://github.com/NixOS/nixpkgs/commit/56dc21b378045d916eb5c77139da8e9be296c6e3)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/17857411948

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- amnezia-vpn

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- amnezia-vpn

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- amnezia-vpn

---

Error logs: `x86_64-darwin`

amnezia-vpn
<pre>[ 70%] Building CXX object client/CMakeFiles/AmneziaVPN.dir/core/api/apiUtils.cpp.o
[ 70%] Building CXX object client/CMakeFiles/AmneziaVPN.dir/mozilla/models/server.cpp.o
[ 71%] Building CXX object client/CMakeFiles/AmneziaVPN.dir/mozilla/shared/ipaddress.cpp.o
[ 71%] Building CXX object client/CMakeFiles/AmneziaVPN.dir/mozilla/shared/leakdetector.cpp.o
[ 72%] Building CXX object client/CMakeFiles/AmneziaVPN.dir/mozilla/localsocketcontroller.cpp.o
[ 72%] Building CXX object client/CMakeFiles/AmneziaVPN.dir/platforms/ios/QRCodeReaderBase.cpp.o
[ 72%] Building CXX object client/CMakeFiles/AmneziaVPN.dir/platforms/macos/macosutils.mm.o
[ 73%] Building CXX object client/CMakeFiles/AmneziaVPN.dir/platforms/macos/macosstatusicon.mm.o
[ 73%] Building CXX object client/CMakeFiles/AmneziaVPN.dir/ui/macos_util.mm.o
/nix/build/nix-build-amnezia-vpn-4.8.10.0.drv-9767-2929456081/source/client/platforms/macos/macosutils.mm:54:14: error: use of undeclared identifier &#x27;SMAppService&#x27;
   54 |       if (![[SMAppService mainAppService] registerAndReturnError: &amp; error]) {
      |              ^
/nix/build/nix-build-amnezia-vpn-4.8.10.0.drv-9767-2929456081/source/client/platforms/macos/macosutils.mm:60:14: error: use of undeclared identifier &#x27;SMAppService&#x27;
   60 |       if (![[SMAppService mainAppService] unregisterAndReturnError: &amp; error]) {
      |              ^
2 errors generated.
make[2]: *** [client/CMakeFiles/AmneziaVPN.dir/build.make:15055: client/CMakeFiles/AmneziaVPN.dir/platforms/macos/macosutils.mm.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:227: client/CMakeFiles/AmneziaVPN.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- amnezia-vpn

---

Error logs: `aarch64-darwin`

amnezia-vpn
<pre>      QMetaTypeIdQObject&lt;InterfaceConfig, 512&gt;::qt_metatype_id() in mocs_compilation.cpp.o
      QtPrivate::QDebugStreamOperatorForType&lt;NetworkWatcherImpl::TransportType, true&gt;::debugStream(QtPrivate::QMetaTypeInterface const*, QDebug&amp;, void const*) in mocs_compilation.cpp.o
      ...
  &quot;_qt_version_tag_6_9&quot;, referenced from:
      _qt_version_tag_6_9_use in mocs_compilation.cpp.o
      _qt_version_tag_6_9_use in utilities.cpp.o
      _qt_version_tag_6_9_use in secure_qsettings.cpp.o
      _qt_version_tag_6_9_use in networkUtilities.cpp.o
      _qt_version_tag_6_9_use in ipcserver.cpp.o
      _qt_version_tag_6_9_use in ipcserverprocess.cpp.o
      _qt_version_tag_6_9_use in ipctun2socksprocess.cpp.o
      ...
     (maybe you meant: _qt_version_tag_6_9_use)
ld: symbol(s) not found for architecture x86_64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [service/server/CMakeFiles/AmneziaVPN-service.dir/build.make:938: service/server/AmneziaVPN-service] Error 1
make[1]: *** [CMakeFiles/Makefile2:620: service/server/CMakeFiles/AmneziaVPN-service.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 45%] Built target AmneziaVPN_autogen
make: *** [Makefile:136: all] Error 2</pre>
