From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.libopenshot: 0.4.0 -> 0.6.0
Date: Tue, 07 Apr 2026 03:18:32 +0000
Message-ID: <507464.c4196252282@nixpkgs.nixlore.dev>
In-Reply-To: <507464@nixpkgs.nixlore.dev>
References: <507464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507464#issuecomment-4196252282
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507464`
Commit: [`5ea9bb5082419b76850f9340771d40dd4e1ca1a3`](https://github.com/NixOS/nixpkgs/commit/5ea9bb5082419b76850f9340771d40dd4e1ca1a3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ea9bb5082419b76850f9340771d40dd4e1ca1a3..pull/507464/head))
Merge: [`a2f8dd9f4696becd26eeeeecd27b70c7257fb637`](https://github.com/NixOS/nixpkgs/commit/a2f8dd9f4696becd26eeeeecd27b70c7257fb637)

Logs: https://github.com/tree-sapii/nixpkgs-review-gha/actions/runs/24062439874

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- openshot-qt
- openshot-qt.dist

  :x: 1 package failed to build:

- libsForQt5.libopenshot (plasma5Packages.libopenshot)

---

Error logs: `x86_64-linux`

libsForQt5.libopenshot
<pre>-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done

Generating build files for OpenShot with CMake 4.1.2
  Building libopenshot (version 0.6.0)
  SO/API/ABI Version: 29

CMake Error at src/CMakeLists.txt:187 (find_package):
  Could not find a configuration file for package &quot;OpenShotAudio&quot; that is
  compatible with requested version &quot;0.6.0&quot;.

  The following configuration files were considered but not accepted:

    /nix/store/qk4m4fqgk55bq94y8pcqxr00k085x0ji-libopenshot-audio-0.4.0/lib/cmake/OpenShotAudio/OpenShotAudioConfig.cmake, version: 0.4.0

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- openshot-qt
- openshot-qt.dist

  :x: 1 package failed to build:

- libsForQt5.libopenshot (plasma5Packages.libopenshot)

---

Error logs: `aarch64-linux`

libsForQt5.libopenshot
<pre>-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/waack2w5n0208w1qy7pxnwxbsq2n26vm-gcc-wrapper-15.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done

Generating build files for OpenShot with CMake 4.1.2
  Building libopenshot (version 0.6.0)
  SO/API/ABI Version: 29

CMake Error at src/CMakeLists.txt:187 (find_package):
  Could not find a configuration file for package &quot;OpenShotAudio&quot; that is
  compatible with requested version &quot;0.6.0&quot;.

  The following configuration files were considered but not accepted:

    /nix/store/jbl98g9m5a6m09ssjhs11yf27ms86y4z-libopenshot-audio-0.4.0/lib/cmake/OpenShotAudio/OpenShotAudioConfig.cmake, version: 0.4.0

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages marked as broken and skipped:

- openshot-qt
- openshot-qt.dist

  :x: 1 package failed to build:

- libsForQt5.libopenshot (plasma5Packages.libopenshot)

---

Error logs: `x86_64-darwin`

libsForQt5.libopenshot
<pre>-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/para3x3q9gsaq12zhw6zxnvbid9rviii-clang-wrapper-21.1.8/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done

Generating build files for OpenShot with CMake 4.1.2
  Building libopenshot (version 0.6.0)
  SO/API/ABI Version: 29

CMake Error at src/CMakeLists.txt:187 (find_package):
  Could not find a configuration file for package &quot;OpenShotAudio&quot; that is
  compatible with requested version &quot;0.6.0&quot;.

  The following configuration files were considered but not accepted:

    /nix/store/v998dz4m6xqxcclff3kxkxi8d1h7as7k-libopenshot-audio-0.4.0/lib/cmake/OpenShotAudio/OpenShotAudioConfig.cmake, version: 0.4.0

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages marked as broken and skipped:

- openshot-qt
- openshot-qt.dist

  :x: 1 package failed to build:

- libsForQt5.libopenshot (plasma5Packages.libopenshot)

---

Error logs: `aarch64-darwin`

libsForQt5.libopenshot
<pre>-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/s7qlr26bmc6n4r607scz8iiwcg6yg4ic-clang-wrapper-21.1.8/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done

Generating build files for OpenShot with CMake 4.1.2
  Building libopenshot (version 0.6.0)
  SO/API/ABI Version: 29

CMake Error at src/CMakeLists.txt:187 (find_package):
  Could not find a configuration file for package &quot;OpenShotAudio&quot; that is
  compatible with requested version &quot;0.6.0&quot;.

  The following configuration files were considered but not accepted:

    /nix/store/408887h2f0wxjls1dz6caid01baxa928-libopenshot-audio-0.4.0/lib/cmake/OpenShotAudio/OpenShotAudioConfig.cmake, version: 0.4.0

-- Configuring incomplete, errors occurred!</pre>
