From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeshift: add man output
Date: Tue, 11 Nov 2025 00:19:55 +0000
Message-ID: <460510.c3514450123@nixpkgs.nixlore.dev>
In-Reply-To: <460510@nixpkgs.nixlore.dev>
References: <460510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460510#issuecomment-3514450123
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460510`
Commit: [`268d51896f0e3c84960c8434248338a3438a03fa`](https://github.com/NixOS/nixpkgs/commit/268d51896f0e3c84960c8434248338a3438a03fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/268d51896f0e3c84960c8434248338a3438a03fa..pull/460510/head))
Merge: [`4e4bdba2e925d9d79f70191e263d428b36047050`](https://github.com/NixOS/nixpkgs/commit/4e4bdba2e925d9d79f70191e263d428b36047050)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/19250296684

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- timeshift
- timeshift-minimal
- timeshift-minimal.man
- timeshift.man

  :white_check_mark: 2 packages built:

- timeshift-unwrapped
- timeshift-unwrapped.man

---

Error logs: `x86_64-linux`

timeshift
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
shrinking RPATHs of ELF executables and libraries in /nix/store/zgr7i57pa4frlpcsw0r8p7h98vrxfimz-timeshift-25.07.7
shrinking /nix/store/zgr7i57pa4frlpcsw0r8p7h98vrxfimz-timeshift-25.07.7/bin/timeshift
shrinking /nix/store/zgr7i57pa4frlpcsw0r8p7h98vrxfimz-timeshift-25.07.7/bin/timeshift-gtk
checking for references to /build/ in /nix/store/zgr7i57pa4frlpcsw0r8p7h98vrxfimz-timeshift-25.07.7...
patching script interpreter paths in /nix/store/zgr7i57pa4frlpcsw0r8p7h98vrxfimz-timeshift-25.07.7</pre>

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

  :x: 4 packages failed to build:

- timeshift
- timeshift-minimal
- timeshift-minimal.man
- timeshift.man

  :white_check_mark: 2 packages built:

- timeshift-unwrapped
- timeshift-unwrapped.man

---

Error logs: `aarch64-linux`

timeshift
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
shrinking RPATHs of ELF executables and libraries in /nix/store/z00lp5bnmi5vi30wgqmgd0zyif00ylyw-timeshift-25.07.7
shrinking /nix/store/z00lp5bnmi5vi30wgqmgd0zyif00ylyw-timeshift-25.07.7/bin/timeshift
shrinking /nix/store/z00lp5bnmi5vi30wgqmgd0zyif00ylyw-timeshift-25.07.7/bin/timeshift-gtk
checking for references to /build/ in /nix/store/z00lp5bnmi5vi30wgqmgd0zyif00ylyw-timeshift-25.07.7...
patching script interpreter paths in /nix/store/z00lp5bnmi5vi30wgqmgd0zyif00ylyw-timeshift-25.07.7</pre>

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

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
