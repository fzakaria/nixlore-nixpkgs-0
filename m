From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeshift: add man output
Date: Tue, 11 Nov 2025 00:56:24 +0000
Message-ID: <460510.c3514521178@nixpkgs.nixlore.dev>
In-Reply-To: <460510@nixpkgs.nixlore.dev>
References: <460510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460510#issuecomment-3514521178
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460510`
Commit: [`2067f92857d740cd845d86c47e6fbf22b0e9b9c8`](https://github.com/NixOS/nixpkgs/commit/2067f92857d740cd845d86c47e6fbf22b0e9b9c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2067f92857d740cd845d86c47e6fbf22b0e9b9c8..pull/460510/head))
Merge: [`3bfbb9aca158ddf9847825c0ec6c5c035f16d328`](https://github.com/NixOS/nixpkgs/commit/3bfbb9aca158ddf9847825c0ec6c5c035f16d328)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/19251057439

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- timeshift-minimal
- timeshift-minimal.man

  :white_check_mark: 3 packages built:

- timeshift
- timeshift-unwrapped
- timeshift-unwrapped.man

---

Error logs: `x86_64-linux`

timeshift-minimal
<pre>/nix/store/814i0l2nldj14aaxzczmkkac9zaqp1px-timeshift-25.07.7/share/locale/zh_TW:
/nix/store/814i0l2nldj14aaxzczmkkac9zaqp1px-timeshift-25.07.7/share/locale/zh_TW/LC_MESSAGES:
/nix/store/814i0l2nldj14aaxzczmkkac9zaqp1px-timeshift-25.07.7/share/applications:
/nix/store/814i0l2nldj14aaxzczmkkac9zaqp1px-timeshift-25.07.7/share/metainfo:
/nix/store/814i0l2nldj14aaxzczmkkac9zaqp1px-timeshift-25.07.7/bin:
/nix/store/814i0l2nldj14aaxzczmkkac9zaqp1px-timeshift-25.07.7/etc:
/nix/store/814i0l2nldj14aaxzczmkkac9zaqp1px-timeshift-25.07.7/etc/timeshift:
Running phase: gappsWrapperArgsHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;gappsWrapperArgsHook&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/8hnl2kc1xnfgrc93m66gqzcyja1bd4la-timeshift-25.07.7
shrinking /nix/store/8hnl2kc1xnfgrc93m66gqzcyja1bd4la-timeshift-25.07.7/bin/timeshift
shrinking /nix/store/8hnl2kc1xnfgrc93m66gqzcyja1bd4la-timeshift-25.07.7/bin/timeshift-gtk
checking for references to /build/ in /nix/store/8hnl2kc1xnfgrc93m66gqzcyja1bd4la-timeshift-25.07.7...
patching script interpreter paths in /nix/store/8hnl2kc1xnfgrc93m66gqzcyja1bd4la-timeshift-25.07.7</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- timeshift-minimal
- timeshift-minimal.man

  :white_check_mark: 3 packages built:

- timeshift
- timeshift-unwrapped
- timeshift-unwrapped.man

---

Error logs: `aarch64-linux`

timeshift-minimal
<pre>/nix/store/3iqwjx8xfbj3d11qn8yzhqwgbm64qmmc-timeshift-25.07.7/share/locale/zh_TW:
/nix/store/3iqwjx8xfbj3d11qn8yzhqwgbm64qmmc-timeshift-25.07.7/share/locale/zh_TW/LC_MESSAGES:
/nix/store/3iqwjx8xfbj3d11qn8yzhqwgbm64qmmc-timeshift-25.07.7/share/applications:
/nix/store/3iqwjx8xfbj3d11qn8yzhqwgbm64qmmc-timeshift-25.07.7/share/metainfo:
/nix/store/3iqwjx8xfbj3d11qn8yzhqwgbm64qmmc-timeshift-25.07.7/bin:
/nix/store/3iqwjx8xfbj3d11qn8yzhqwgbm64qmmc-timeshift-25.07.7/etc:
/nix/store/3iqwjx8xfbj3d11qn8yzhqwgbm64qmmc-timeshift-25.07.7/etc/timeshift:
Running phase: gappsWrapperArgsHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;gappsWrapperArgsHook&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/z4r0l0n9frp1iqq06gk0shbyxrja17k7-timeshift-25.07.7
shrinking /nix/store/z4r0l0n9frp1iqq06gk0shbyxrja17k7-timeshift-25.07.7/bin/timeshift
shrinking /nix/store/z4r0l0n9frp1iqq06gk0shbyxrja17k7-timeshift-25.07.7/bin/timeshift-gtk
checking for references to /build/ in /nix/store/z4r0l0n9frp1iqq06gk0shbyxrja17k7-timeshift-25.07.7...
patching script interpreter paths in /nix/store/z4r0l0n9frp1iqq06gk0shbyxrja17k7-timeshift-25.07.7</pre>
