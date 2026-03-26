From: "aoli-al" <aoli-al@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Thu, 26 Mar 2026 17:59:05 +0000
Message-ID: <485812.c4137046428@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-4137046428
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485812`
Commit: [`676107348c722d2d2724759651f19b3f41bcbf3b`](https://github.com/NixOS/nixpkgs/commit/676107348c722d2d2724759651f19b3f41bcbf3b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/676107348c722d2d2724759651f19b3f41bcbf3b..pull/485812/head))
Merge: [`d845ee7c963513692b6f8ebf837287f5caeab98f`](https://github.com/NixOS/nixpkgs/commit/d845ee7c963513692b6f8ebf837287f5caeab98f)

Logs: https://github.com/aoli-al/nixpkgs-review-gha/actions/runs/23608241357

---
### `x86_64-linux`

  :x: 19 packages failed to build:

- animeko
- jetbrains.clion
- jetbrains.datagrip
- jetbrains.dataspell
- jetbrains.gateway
- jetbrains.goland
- jetbrains.idea
- jetbrains.idea-oss
- jetbrains.jcef
- jetbrains.jdk
- jetbrains.jdk.debug
- jetbrains.mps
- jetbrains.phpstorm
- jetbrains.pycharm
- jetbrains.pycharm-oss
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm

  :white_check_mark: 2 packages built:

- jetbrains.jdk-no-jcef
- jetbrains.jdk-no-jcef.debug

---

Error logs: `x86_64-linux`

jetbrains.jcef
<pre>[349/351] Building CXX object remote/CMakeFiles/cef_server.dir/browser/RemoteClient.cpp.o
In file included from /build/source/remote/browser/../handlers/../RpcExecutor.h:6,
                 from /build/source/remote/browser/../handlers/RemoteClientHandler.h:6,
                 from /build/source/remote/browser/RemoteClient.cpp:4:
/build/source/remote/browser/../handlers/../log/Log.h:108:9: warning: &#x27;__FILE_NAME__&#x27; redefined [-Wbuiltin-macro-redefined]
  108 | #define __FILE_NAME__  __FILE__
      |         ^~~~~~~~~~~~~
[350/351] Building CXX object remote/CMakeFiles/cef_server.dir/browser/RemoteBrowser.cpp.o
In file included from /build/source/remote/browser/../handlers/../RpcExecutor.h:6,
                 from /build/source/remote/browser/../handlers/RemoteClientHandler.h:6,
                 from /build/source/remote/browser/RemoteBrowser.cpp:5:
/build/source/remote/browser/../handlers/../log/Log.h:108:9: warning: &#x27;__FILE_NAME__&#x27; redefined [-Wbuiltin-macro-redefined]
  108 | #define __FILE_NAME__  __FILE__
      |         ^~~~~~~~~~~~~
[351/351] Linking CXX executable remote/Release/cef_server
Failed to locateorg.apache.tools.ant.Main
ant.home: /nix/store/ydrc6glnbvqh244a5kvgcwx9m3dv7gbc-ant-1.10.15/share/ant
Classpath: /nix/store/ydrc6glnbvqh244a5kvgcwx9m3dv7gbc-ant-1.10.15/share/ant/lib/ant-launcher.jar
Launcher JAR: /nix/store/ydrc6glnbvqh244a5kvgcwx9m3dv7gbc-ant-1.10.15/share/ant/lib/ant-launcher.jar
Launcher Directory: /nix/store/ydrc6glnbvqh244a5kvgcwx9m3dv7gbc-ant-1.10.15/share/ant/lib</pre>

---
### `aarch64-linux`

  :x: 18 packages failed to build:

- jetbrains.clion
- jetbrains.datagrip
- jetbrains.dataspell
- jetbrains.gateway
- jetbrains.goland
- jetbrains.idea
- jetbrains.idea-oss
- jetbrains.jcef
- jetbrains.jdk
- jetbrains.jdk.debug
- jetbrains.mps
- jetbrains.phpstorm
- jetbrains.pycharm
- jetbrains.pycharm-oss
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm

  :white_check_mark: 2 packages built:

- jetbrains.jdk-no-jcef
- jetbrains.jdk-no-jcef.debug

---

Error logs: `aarch64-linux`

jetbrains.jcef
<pre>[349/351] Building CXX object remote/CMakeFiles/cef_server.dir/browser/RemoteClient.cpp.o
In file included from /build/source/remote/browser/../handlers/../RpcExecutor.h:6,
                 from /build/source/remote/browser/../handlers/RemoteClientHandler.h:6,
                 from /build/source/remote/browser/RemoteClient.cpp:4:
/build/source/remote/browser/../handlers/../log/Log.h:108:9: warning: &#x27;__FILE_NAME__&#x27; redefined [-Wbuiltin-macro-redefined]
  108 | #define __FILE_NAME__  __FILE__
      |         ^~~~~~~~~~~~~
[350/351] Building CXX object remote/CMakeFiles/cef_server.dir/browser/RemoteBrowser.cpp.o
In file included from /build/source/remote/browser/../handlers/../RpcExecutor.h:6,
                 from /build/source/remote/browser/../handlers/RemoteClientHandler.h:6,
                 from /build/source/remote/browser/RemoteBrowser.cpp:5:
/build/source/remote/browser/../handlers/../log/Log.h:108:9: warning: &#x27;__FILE_NAME__&#x27; redefined [-Wbuiltin-macro-redefined]
  108 | #define __FILE_NAME__  __FILE__
      |         ^~~~~~~~~~~~~
[351/351] Linking CXX executable remote/Release/cef_server
Failed to locateorg.apache.tools.ant.Main
ant.home: /nix/store/h4lsj3469anbpgkm3d6ll8bbs0i4n5fg-ant-1.10.15/share/ant
Classpath: /nix/store/h4lsj3469anbpgkm3d6ll8bbs0i4n5fg-ant-1.10.15/share/ant/lib/ant-launcher.jar
Launcher JAR: /nix/store/h4lsj3469anbpgkm3d6ll8bbs0i4n5fg-ant-1.10.15/share/ant/lib/ant-launcher.jar
Launcher Directory: /nix/store/h4lsj3469anbpgkm3d6ll8bbs0i4n5fg-ant-1.10.15/share/ant/lib</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
