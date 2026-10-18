From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appimage-run{-tests}: set pname and version
Date: Sun, 18 Oct 2026 12:56:57 +0000
Message-ID: <551089.c6250183448@nixpkgs.nixlore.dev>
In-Reply-To: <551089@nixpkgs.nixlore.dev>
References: <551089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551089#issuecomment-6250183448
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551089`
Commit: `36d742247fc99dca4c21ffb408af497cc3f71ba2`

---
### `x86_64-linux`

  ⏩ 1 package blacklisted:

- appimage-run-tests

  ❌ 1 package failed to build:

- gearlever

  ✅ 2 packages built:

- appimage-run
- ldtk

---

gearlever
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Removing /nix/store/riksf6x8vpzhra0zsfs0qrfr576b716l-gearlever-3.4.7/share/icons/hicolor/icon-theme.cache
Running phase: mimeinfoPreFixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;mimeinfoPreFixupPhase&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/riksf6x8vpzhra0zsfs0qrfr576b716l-gearlever-3.4.7
shrinking /nix/store/riksf6x8vpzhra0zsfs0qrfr576b716l-gearlever-3.4.7/share/gearlever/gearlever/assets/demo.AppImage
checking for references to /build/ in /nix/store/riksf6x8vpzhra0zsfs0qrfr576b716l-gearlever-3.4.7...
patching script interpreter paths in /nix/store/riksf6x8vpzhra0zsfs0qrfr576b716l-gearlever-3.4.7
stripping (with command strip and flags -S -p) in /nix/store/riksf6x8vpzhra0zsfs0qrfr576b716l-gearlever-3.4.7/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/riksf6x8vpzhra0zsfs0qrfr576b716l-gearlever-3.4.7/bin/gearlever&#x27;...
&lt;stdin&gt;: In function ‘main’:
&lt;stdin&gt;:62:6: error: #error makeCWrapper: Unknown argument ${gappsWrapperArgs[@]}
&lt;stdin&gt;:63:6: error: #error makeCWrapper: Unknown argument --prefix PATH : /nix/store/3dl20ncpnlxr3ls3235smsg5ln849a1d-file-5.48/bin:/nix/store/90s57svwlkmix0pyd5wmz21ml95pzy2r-7zz-26.04/bin:/nix/store/bxaddvz98rw7pn24gcrjix69q6np2gq8-which-2.25/bin:/nix/store/siwnpkzg5hqnwg2i2g2msjg7f0m0d7km-appimage-run-0/bin:/nix/store/2yk15wvidbavx4317k5rvnpgzfklxqlx-desktop-file-utils-0.28/bin:/nix/store/ng1lsxpjllx5fw5s67yln65yikfmdl56-gtk4-4.22.4-dev/bin:/nix/store/0a584d1b9csvk900bdg4pf7vzkx1v7jl-binutils-wrapper-2.46/bin:/nix/store/zgp5zdzv2dns0z6zdshxqabg9kaqxghb-libnotify-0.8.8/bin:/nix/store/ikwswpy7kywh05p4a9w9f83lwld8c7si-dwarfs-0.15.8/bin:/nix/store/986sr0g2d92gsnrjn0kvb6gnxfmw8srg-squashfs-tools-4.7.5/bin</pre>
