From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterbird: init at 140.11.0esr-bb23
Date: Sun, 07 Jun 2026 11:55:16 +0000
Message-ID: <528210.c4642437432@nixpkgs.nixlore.dev>
In-Reply-To: <528210@nixpkgs.nixlore.dev>
References: <528210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528210#issuecomment-4642437432
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528210`
Commit: `64438b57119d6895698b2bbf5f7d0479c3f26de8`

---
### `aarch64-darwin`

  :x: 10 packages failed to build:

- betterbird-unwrapped
- eyewitness
- firefox-beta-unwrapped
- firefox-devedition-unwrapped
- firefox-esr-unwrapped (firefox-esr-140-unwrapped)
- firefox-unwrapped
- librewolf-unwrapped
- thunderbird-140-unwrapped (thunderbird-esr-unwrapped, thunderbirdPackages.thunderbird-140, thunderbirdPackages.thunderbird-esr)
- thunderbird-unwrapped (thunderbird-latest-unwrapped, thunderbirdPackages.thunderbird, thunderbirdPackages.thunderbird-latest)
- zotero

---

Error logs: `aarch64-darwin`

firefox-beta-unwrapped
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/s7mlj7rir4hwkp63yw41nchar8jcka7m-firefox-151.0b9.source.tar.xz
/nix/store/57hlqxkb85vs65gpcl4b50g1j4l71s4m-stdenv-darwin/setup: line 1286:  1193 Killed: 9                  XZ_OPT=&quot;--threads=$NIX_BUILD_CORES&quot; xz -d &lt; &quot;$fn&quot;
tar: This does not look like a tar archive
tar: Exiting with failure status due to previous errors
do not know how to unpack source archive /nix/store/s7mlj7rir4hwkp63yw41nchar8jcka7m-firefox-151.0b9.source.tar.xz</pre>

firefox-devedition-unwrapped
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/vn08hafzlmsm57f125ra4y21la2s16ka-firefox-152.0b1.source.tar.xz
/nix/store/57hlqxkb85vs65gpcl4b50g1j4l71s4m-stdenv-darwin/setup: line 1286:   940 Killed: 9                  XZ_OPT=&quot;--threads=$NIX_BUILD_CORES&quot; xz -d &lt; &quot;$fn&quot;
tar: This does not look like a tar archive
tar: Exiting with failure status due to previous errors
do not know how to unpack source archive /nix/store/vn08hafzlmsm57f125ra4y21la2s16ka-firefox-152.0b1.source.tar.xz</pre>

firefox-esr-unwrapped
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/glm2k8r9yva4n1pbqrigak9yb52x3d7q-firefox-140.11.0esr.source.tar.xz
/nix/store/57hlqxkb85vs65gpcl4b50g1j4l71s4m-stdenv-darwin/setup: line 1286:   136 Killed: 9                  XZ_OPT=&quot;--threads=$NIX_BUILD_CORES&quot; xz -d &lt; &quot;$fn&quot;
tar: This does not look like a tar archive
tar: Exiting with failure status due to previous errors
do not know how to unpack source archive /nix/store/glm2k8r9yva4n1pbqrigak9yb52x3d7q-firefox-140.11.0esr.source.tar.xz</pre>

firefox-unwrapped
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/782pcb7dhf91ypx3jrczg423kvba2qml-firefox-151.0.3.source.tar.xz
/nix/store/57hlqxkb85vs65gpcl4b50g1j4l71s4m-stdenv-darwin/setup: line 1286:  1121 Killed: 9                  XZ_OPT=&quot;--threads=$NIX_BUILD_CORES&quot; xz -d &lt; &quot;$fn&quot;
tar: This does not look like a tar archive
tar: Exiting with failure status due to previous errors
do not know how to unpack source archive /nix/store/782pcb7dhf91ypx3jrczg423kvba2qml-firefox-151.0.3.source.tar.xz</pre>

librewolf-unwrapped
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/cs1vl4xyszvcm5wchirv20zw8wbps7vr-firefox-151.0.2.source.tar.xz
/nix/store/57hlqxkb85vs65gpcl4b50g1j4l71s4m-stdenv-darwin/setup: line 1286:   891 Killed: 9                  XZ_OPT=&quot;--threads=$NIX_BUILD_CORES&quot; xz -d &lt; &quot;$fn&quot;
tar: This does not look like a tar archive
tar: Exiting with failure status due to previous errors
do not know how to unpack source archive /nix/store/cs1vl4xyszvcm5wchirv20zw8wbps7vr-firefox-151.0.2.source.tar.xz</pre>

thunderbird-140-unwrapped
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/fvrxzvrfz3fbghb62svgqd3988220a13-thunderbird-140.11.1esr.source.tar.xz
/nix/store/57hlqxkb85vs65gpcl4b50g1j4l71s4m-stdenv-darwin/setup: line 1286:  1498 Killed: 9                  XZ_OPT=&quot;--threads=$NIX_BUILD_CORES&quot; xz -d &lt; &quot;$fn&quot;
tar: This does not look like a tar archive
tar: Exiting with failure status due to previous errors
do not know how to unpack source archive /nix/store/fvrxzvrfz3fbghb62svgqd3988220a13-thunderbird-140.11.1esr.source.tar.xz</pre>

thunderbird-unwrapped
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/jdc3cak9qbmp4k7cq96jhyyibbiffmc9-thunderbird-151.0.1.source.tar.xz
/nix/store/57hlqxkb85vs65gpcl4b50g1j4l71s4m-stdenv-darwin/setup: line 1286:  2844 Killed: 9                  XZ_OPT=&quot;--threads=$NIX_BUILD_CORES&quot; xz -d &lt; &quot;$fn&quot;
tar: This does not look like a tar archive
tar: Exiting with failure status due to previous errors
do not know how to unpack source archive /nix/store/jdc3cak9qbmp4k7cq96jhyyibbiffmc9-thunderbird-151.0.1.source.tar.xz</pre>
