From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caesium-image-compressor: init at 2.8.5
Date: Fri, 05 Dec 2025 07:34:57 +0000
Message-ID: <429347.c3615642951@nixpkgs.nixlore.dev>
In-Reply-To: <429347@nixpkgs.nixlore.dev>
References: <429347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429347#issuecomment-3615642951
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429347`
Commit: [`2d69c7882c54af551280ad412dafe6cba7fe9ca5`](https://github.com/NixOS/nixpkgs/commit/2d69c7882c54af551280ad412dafe6cba7fe9ca5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d69c7882c54af551280ad412dafe6cba7fe9ca5..pull/429347/head))
Merge: [`dea1c3033de688fe875ac4f41d687046785142b0`](https://github.com/NixOS/nixpkgs/commit/dea1c3033de688fe875ac4f41d687046785142b0)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/19955728327

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- caesium-image-compressor
- libcaesium

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- caesium-image-compressor
- libcaesium

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- caesium-image-compressor

  :white_check_mark: 1 package built:

- libcaesium

---

Error logs: `x86_64-darwin`

caesium-image-compressor
<pre>ld: warning: dylib (/nix/store/f3llnzcw5j6mhx3iq23y1z3b1siwd0rs-qtbase-6.10.1/lib/QtConcurrent.framework/Versions/A/QtConcurrent) was built for newer macOS version (13.0) than being linked (11.0)
ld: warning: dylib (/nix/store/f3llnzcw5j6mhx3iq23y1z3b1siwd0rs-qtbase-6.10.1/lib/QtWidgets.framework/Versions/A/QtWidgets) was built for newer macOS version (13.0) than being linked (11.0)
ld: warning: dylib (/nix/store/f3llnzcw5j6mhx3iq23y1z3b1siwd0rs-qtbase-6.10.1/lib/QtNetwork.framework/Versions/A/QtNetwork) was built for newer macOS version (13.0) than being linked (11.0)
ld: warning: dylib (/nix/store/7jjfhlr8yn3skjlw8dwmb41zn5qpsz5v-qtsvg-6.10.1/lib/QtSvg.framework/Versions/A/QtSvg) was built for newer macOS version (14.0) than being linked (11.0)
ld: warning: dylib (/nix/store/f3llnzcw5j6mhx3iq23y1z3b1siwd0rs-qtbase-6.10.1/lib/QtGui.framework/Versions/A/QtGui) was built for newer macOS version (13.0) than being linked (11.0)
ld: warning: dylib (/nix/store/f3llnzcw5j6mhx3iq23y1z3b1siwd0rs-qtbase-6.10.1/lib/QtCore.framework/Versions/A/QtCore) was built for newer macOS version (13.0) than being linked (11.0)
ld: warning: dylib (/nix/store/21zibrlasg9w62r32mfgmx7cq8cv71jl-gettext-0.25.1/lib/libintl.dylib) was built for newer macOS version (14.0) than being linked (11.0)
[100%] Built target caesium_image_compressor
Install the project...
-- Install configuration: &quot;Release&quot;
-- Installing: /nix/store/hrydfp57ki8h50xhacp1h2di7acdab7p-caesium-image-compressor-2.8.5/bin/Caesium Image Compressor
Running phase: qtOwnPathsHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtOwnPathsHook&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
wrapping Qt applications in /nix/store/hrydfp57ki8h50xhacp1h2di7acdab7p-caesium-image-compressor-2.8.5/bin /nix/store/hrydfp57ki8h50xhacp1h2di7acdab7p-caesium-image-compressor-2.8.5/sbin /nix/store/hrydfp57ki8h50xhacp1h2di7acdab7p-caesium-image-compressor-2.8.5/libexec /nix/store/hrydfp57ki8h50xhacp1h2di7acdab7p-caesium-image-compressor-2.8.5/Applications
wrapping /nix/store/hrydfp57ki8h50xhacp1h2di7acdab7p-caesium-image-compressor-2.8.5/bin/Caesium Image Compressor
checking for references to /nix/build/nix-14351-510297731/ in /nix/store/hrydfp57ki8h50xhacp1h2di7acdab7p-caesium-image-compressor-2.8.5...
patching script interpreter paths in /nix/store/hrydfp57ki8h50xhacp1h2di7acdab7p-caesium-image-compressor-2.8.5
stripping (with command strip and flags -S) in  /nix/store/hrydfp57ki8h50xhacp1h2di7acdab7p-caesium-image-compressor-2.8.5/bin</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- caesium-image-compressor

  :white_check_mark: 1 package built:

- libcaesium

---

Error logs: `aarch64-darwin`

caesium-image-compressor
<pre>ld: warning: dylib (/nix/store/s3y5vpdhz5mk313jpsbl8nq7vgfr2yip-qtbase-6.10.1/lib/QtConcurrent.framework/Versions/A/QtConcurrent) was built for newer macOS version (13.0) than being linked (11.0)
ld: warning: dylib (/nix/store/nds3y32yx9q9rswfdb79xz37w3hsh855-qtsvg-6.10.1/lib/QtSvg.framework/Versions/A/QtSvg) was built for newer macOS version (14.0) than being linked (11.0)
ld: warning: dylib (/nix/store/s3y5vpdhz5mk313jpsbl8nq7vgfr2yip-qtbase-6.10.1/lib/QtWidgets.framework/Versions/A/QtWidgets) was built for newer macOS version (13.0) than being linked (11.0)
ld: warning: dylib (/nix/store/s3y5vpdhz5mk313jpsbl8nq7vgfr2yip-qtbase-6.10.1/lib/QtNetwork.framework/Versions/A/QtNetwork) was built for newer macOS version (13.0) than being linked (11.0)
ld: warning: dylib (/nix/store/s3y5vpdhz5mk313jpsbl8nq7vgfr2yip-qtbase-6.10.1/lib/QtGui.framework/Versions/A/QtGui) was built for newer macOS version (13.0) than being linked (11.0)
ld: warning: dylib (/nix/store/s3y5vpdhz5mk313jpsbl8nq7vgfr2yip-qtbase-6.10.1/lib/QtCore.framework/Versions/A/QtCore) was built for newer macOS version (13.0) than being linked (11.0)
ld: warning: dylib (/nix/store/69pxcqvnlmdwmd8v2x0nld0iw354nc11-gettext-0.25.1/lib/libintl.dylib) was built for newer macOS version (14.0) than being linked (11.0)
[100%] Built target caesium_image_compressor
Install the project...
-- Install configuration: &quot;Release&quot;
-- Installing: /nix/store/d84jidg2zlpsqfp7ynlv45qa5nhlrisz-caesium-image-compressor-2.8.5/bin/Caesium Image Compressor
Running phase: qtOwnPathsHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtOwnPathsHook&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
wrapping Qt applications in /nix/store/d84jidg2zlpsqfp7ynlv45qa5nhlrisz-caesium-image-compressor-2.8.5/bin /nix/store/d84jidg2zlpsqfp7ynlv45qa5nhlrisz-caesium-image-compressor-2.8.5/sbin /nix/store/d84jidg2zlpsqfp7ynlv45qa5nhlrisz-caesium-image-compressor-2.8.5/libexec /nix/store/d84jidg2zlpsqfp7ynlv45qa5nhlrisz-caesium-image-compressor-2.8.5/Applications
wrapping /nix/store/d84jidg2zlpsqfp7ynlv45qa5nhlrisz-caesium-image-compressor-2.8.5/bin/Caesium Image Compressor
checking for references to /nix/build/nix-7645-2526831595/ in /nix/store/d84jidg2zlpsqfp7ynlv45qa5nhlrisz-caesium-image-compressor-2.8.5...
patching script interpreter paths in /nix/store/d84jidg2zlpsqfp7ynlv45qa5nhlrisz-caesium-image-compressor-2.8.5
stripping (with command strip and flags -S) in  /nix/store/d84jidg2zlpsqfp7ynlv45qa5nhlrisz-caesium-image-compressor-2.8.5/bin</pre>
