From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-26.11] {alt-tab-macos,ethernet-connection-status,rectangle,stats,swipeaerospace,vzvm}: ensure the builds respect deployment target
Date: Mon, 30 Nov 2026 01:47:59 +0000
Message-ID: <595107.c7266450532@nixpkgs.nixlore.dev>
In-Reply-To: <595107@nixpkgs.nixlore.dev>
References: <595107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595107#issuecomment-7266450532
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works same as the other branch 👍

---
Commit: `3e2759239a58a5b1fd21482d42cd7588cbff2e1c`

---
### `aarch64-darwin` (macOS 15.8.3 host)

  ✅ 7 packages built:

- alt-tab-macos
- darwin.linux-builder-vz
- ethernet-connection-status
- rectangle
- stats
- swipeaerospace
- vzvm

---
### `aarch64-darwin` (macOS 26.2 builder, `--store ssh-ng://…`)

  ✅ 7 packages built:

- alt-tab-macos
- darwin.linux-builder-vz
- ethernet-connection-status
- rectangle
- stats
- swipeaerospace
- vzvm

---
### `aarch64-darwin`: built on macOS 26.2, launched on macOS 15.8.3

Base (`b770637345f008c2ff3ad37e6c79ae5af033b25a`):

  ❌ 6 packages crashed on launch:
<dl>
    <dd>alt-tab-macos
<pre>dyld[90448]: Symbol not found: _swift_coroFrameAlloc
  Referenced from: &lt;DC2E47B6-6C8A-313D-BC0B-468610E0B825&gt; /nix/store/dhvqwxyksf7rb43252szz8mzvgddqpcf-alt-tab-macos-11.7.1/Applications/AltTab.app/Contents/MacOS/AltTab
  Expected in:     &lt;D568D79D-A99F-398D-858D-4E335A2228F6&gt; /usr/lib/swift/libswiftCore.dylib</pre></dd>
    <dd>ethernet-connection-status
<pre>dyld[90492]: Symbol not found: _$s7SwiftUI7SectionV6create10isExpanded7content6header6footerACyxq_q0_GAA7BindingVySbGSg_q_xq0_tFZ
  Referenced from: &lt;E7C99612-A007-36ED-86AE-8C66FA8404E0&gt; /nix/store/12nx6pckgzz77lpik5ns070dy4q8rdma-ethernet-connection-status-1.0.0/Applications/Ethernet Connection Status.app/Contents/MacOS/Ethernet Connection Status
  Expected in:     &lt;5C72517F-A892-3DA7-802E-A46CBD12E462&gt; /System/Library/Frameworks/SwiftUI.framework/Versions/A/SwiftUI</pre></dd>
    <dd>rectangle
<pre>dyld[90464]: Symbol not found: _$s7SwiftUI24_TagTraitWritingModifierVMa
  Referenced from: &lt;90A29454-B85B-373C-900B-5C3E695998A4&gt; /nix/store/03aj7hy99zzc620r2qhbbfhjs9wj019s-rectangle-2.0.4/Applications/Rectangle.app/Contents/MacOS/Rectangle
  Expected in:     &lt;5C72517F-A892-3DA7-802E-A46CBD12E462&gt; /System/Library/Frameworks/SwiftUI.framework/Versions/A/SwiftUI</pre></dd>
    <dd>stats
<pre>dyld[90431]: Symbol not found: _swift_coroFrameAlloc
  Referenced from: &lt;5643DAE8-B576-3582-AD17-22643A8AF657&gt; /nix/store/v6mdzb759128x1cfmis2kayw4cvwl9gd-stats-3.0.21/Applications/Stats.app/Contents/Frameworks/Kit.framework/Kit
  Expected in:     &lt;D568D79D-A99F-398D-858D-4E335A2228F6&gt; /usr/lib/swift/libswiftCore.dylib</pre></dd>
    <dd>swipeaerospace
<pre>dyld[90505]: Library not loaded: /usr/lib/swift/libswift_DarwinFoundation1.dylib
  Referenced from: &lt;5FA61FF7-30D1-35DB-9ADD-41E1DE2FEEBF&gt; /nix/store/7wxhnxsag0m3qld9n2bi2gh5llhmd5x7-blue-socket-2.0.4/lib/libSocket.dylib (built for macOS 26.0 which is newer than running OS)
  Reason: tried: &#x27;/usr/lib/swift/libswift_DarwinFoundation1.dylib&#x27; (no such file), &#x27;/System/Volumes/Preboot/Cryptexes/OS/usr/lib/swift/libswift_DarwinFoundation1.dylib&#x27; (no such file), &#x27;/usr/lib/swift/libswift_DarwinFoundation1.dylib&#x27; (no such file, not in
dyld cache)</pre></dd>
    <dd>vzvm
<pre>dyld[90477]: Library not loaded: /usr/lib/swift/libswift_DarwinFoundation1.dylib
  Referenced from: &lt;000AA4B1-7D3C-3CBD-8D16-FF763781A6E6&gt; /nix/store/k621vl7a58597gfmg56rn63fwyqm8vqf-vzvm-1.1.0/bin/vzvm (built for macOS 26.0 which is newer than running OS)
  Reason: tried: &#x27;/usr/lib/swift/libswift_DarwinFoundation1.dylib&#x27; (no such file), &#x27;/System/Volumes/Preboot/Cryptexes/OS/usr/lib/swift/libswift_DarwinFoundation1.dylib&#x27; (no such file), &#x27;/usr/lib/swift/libswift_DarwinFoundation1.dylib&#x27; (no such file, not in
dyld cache)</pre></dd>
  </dl>

PR (`3e2759239a58a5b1fd21482d42cd7588cbff2e1c`):

  ✅ 6 packages launched:

- alt-tab-macos
- ethernet-connection-status
- rectangle
- stats
- swipeaerospace
- vzvm
