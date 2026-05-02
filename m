From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mullvad-vpn: {2025.14 -> 2026.1, add jackr, airone01 as maintainers, modernize}
Date: Sat, 02 May 2026 11:09:30 +0000
Message-ID: <513943.c4363657618@nixpkgs.nixlore.dev>
In-Reply-To: <513943@nixpkgs.nixlore.dev>
References: <513943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513943#issuecomment-4363657618
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513943`
Commit: [`c6d0e1edfc3fa910f6661d04cb2c2a0f16a2b16d`](https://github.com/NixOS/nixpkgs/commit/c6d0e1edfc3fa910f6661d04cb2c2a0f16a2b16d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c6d0e1edfc3fa910f6661d04cb2c2a0f16a2b16d..pull/513943/head))
Merge: [`8fc72e3b317dce10ffcff1f50341acc46cf31686`](https://github.com/NixOS/nixpkgs/commit/8fc72e3b317dce10ffcff1f50341acc46cf31686)

Logs: https://github.com/airone01/nixpkgs-review-gha/actions/runs/25250501107

---
### `x86_64-linux`

  :x: 1 package failed to build:

- mullvad-vpn

---

Error logs: `x86_64-linux`

mullvad-vpn
<pre>setting interpreter of /nix/store/phqdjcsbd7shbygzfzvp14g5kx6gym16-mullvad-vpn-2026.1/share/mullvad/resources/mullvad-problem-report
searching for dependencies of /nix/store/phqdjcsbd7shbygzfzvp14g5kx6gym16-mullvad-vpn-2026.1/share/mullvad/resources/mullvad-problem-report
    libdbus-1.so.3 -&gt; found: /nix/store/yanmwp5f435ing2nbhwa4v0gdmpl2an1-dbus-1.16.2-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/9rpism89x6lyjcwzzkp6kana25rs03nn-systemd-260.1/lib:/nix/store/fdqacryg2w9kiwb94c9rzfsyff4im8xj-libglvnd-1.7.0/lib:/nix/store/48zpr03lhzxp6k4wn3vpjdx3dm4p1631-libnotify-0.8.8/lib:/nix/store/wl5wl4ns2vkmkv1xsh0jhca546vk2q5g-libappindicator-gtk3-12.10.1+20.10.20200706.1/lib:/nix/store/ysbyz6zabjcg078ssp4l58mhgbr57pbz-wayland-1.24.0/lib:/nix/store/yanmwp5f435ing2nbhwa4v0gdmpl2an1-dbus-1.16.2-lib/lib:/nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
setting interpreter of /nix/store/phqdjcsbd7shbygzfzvp14g5kx6gym16-mullvad-vpn-2026.1/share/mullvad/resources/mullvad-setup
searching for dependencies of /nix/store/phqdjcsbd7shbygzfzvp14g5kx6gym16-mullvad-vpn-2026.1/share/mullvad/resources/mullvad-setup
    libgcc_s.so.1 -&gt; found: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/9rpism89x6lyjcwzzkp6kana25rs03nn-systemd-260.1/lib:/nix/store/fdqacryg2w9kiwb94c9rzfsyff4im8xj-libglvnd-1.7.0/lib:/nix/store/48zpr03lhzxp6k4wn3vpjdx3dm4p1631-libnotify-0.8.8/lib:/nix/store/wl5wl4ns2vkmkv1xsh0jhca546vk2q5g-libappindicator-gtk3-12.10.1+20.10.20200706.1/lib:/nix/store/ysbyz6zabjcg078ssp4l58mhgbr57pbz-wayland-1.24.0/lib:/nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
making symlink relative: /nix/store/phqdjcsbd7shbygzfzvp14g5kx6gym16-mullvad-vpn-2026.1/bin/mullvad-problem-report
making symlink relative: /nix/store/phqdjcsbd7shbygzfzvp14g5kx6gym16-mullvad-vpn-2026.1/bin/.mullvad-vpn-wrapped
making symlink relative: /nix/store/phqdjcsbd7shbygzfzvp14g5kx6gym16-mullvad-vpn-2026.1/bin/.mullvad-gui-wrapped
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 2026.1 in the output of the command /nix/store/phqdjcsbd7shbygzfzvp14g5kx6gym16-mullvad-vpn-2026.1/bin/mullvad-vpn --version
[247:0502/110718.960270:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:166] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I&#x27;m aborting now. You need to make sure that {{storeDir}}/share/mullvad/chrome-sandbox is owned by root and has mode 4755.
Did not find version 2026.1 in the output of the command /nix/store/phqdjcsbd7shbygzfzvp14g5kx6gym16-mullvad-vpn-2026.1/bin/mullvad-vpn --help
[258:0502/110719.478657:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:166] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I&#x27;m aborting now. You need to make sure that {{storeDir}}/share/mullvad/chrome-sandbox is owned by root and has mode 4755.</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mullvad-vpn

---

Error logs: `aarch64-linux`

mullvad-vpn
<pre>    libdbus-1.so.3 -&gt; found: /nix/store/8nwrmqp4snpwf4nkgdn5df8xd5fh1jdv-dbus-1.16.2-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/zf1nv5bf9nc9fbbiqq8z9sxjak1272l1-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/084z7x42nynj9znvqp3c38viqkqvkppx-systemd-260.1/lib:/nix/store/b7acard42diq6cqnmrfrqr4w4xhl7yky-libglvnd-1.7.0/lib:/nix/store/zh0c4ymns8q0yn6mic34zdqnp0r1rc57-libnotify-0.8.8/lib:/nix/store/isrl089y0c7qlf4bl06qrwn4i70vz6k6-libappindicator-gtk3-12.10.1+20.10.20200706.1/lib:/nix/store/8b28cankmrq61mi4wb1psb4g43w5374y-wayland-1.24.0/lib:/nix/store/8nwrmqp4snpwf4nkgdn5df8xd5fh1jdv-dbus-1.16.2-lib/lib:/nix/store/zf1nv5bf9nc9fbbiqq8z9sxjak1272l1-gcc-15.2.0-libgcc/lib
setting interpreter of /nix/store/ldmr899lwinc33jxdjf18b7fj5wffvxd-mullvad-vpn-2026.1/share/mullvad/resources/mullvad-setup
searching for dependencies of /nix/store/ldmr899lwinc33jxdjf18b7fj5wffvxd-mullvad-vpn-2026.1/share/mullvad/resources/mullvad-setup
    libgcc_s.so.1 -&gt; found: /nix/store/zf1nv5bf9nc9fbbiqq8z9sxjak1272l1-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/084z7x42nynj9znvqp3c38viqkqvkppx-systemd-260.1/lib:/nix/store/b7acard42diq6cqnmrfrqr4w4xhl7yky-libglvnd-1.7.0/lib:/nix/store/zh0c4ymns8q0yn6mic34zdqnp0r1rc57-libnotify-0.8.8/lib:/nix/store/isrl089y0c7qlf4bl06qrwn4i70vz6k6-libappindicator-gtk3-12.10.1+20.10.20200706.1/lib:/nix/store/8b28cankmrq61mi4wb1psb4g43w5374y-wayland-1.24.0/lib:/nix/store/zf1nv5bf9nc9fbbiqq8z9sxjak1272l1-gcc-15.2.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
making symlink relative: /nix/store/ldmr899lwinc33jxdjf18b7fj5wffvxd-mullvad-vpn-2026.1/bin/.mullvad-vpn-wrapped
making symlink relative: /nix/store/ldmr899lwinc33jxdjf18b7fj5wffvxd-mullvad-vpn-2026.1/bin/mullvad-problem-report
making symlink relative: /nix/store/ldmr899lwinc33jxdjf18b7fj5wffvxd-mullvad-vpn-2026.1/bin/.mullvad-gui-wrapped
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 2026.1 in the output of the command /nix/store/ldmr899lwinc33jxdjf18b7fj5wffvxd-mullvad-vpn-2026.1/bin/mullvad-vpn --version
[247:0502/110700.620376:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:166] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I&#x27;m aborting now. You need to make sure that {{storeDir}}/share/mullvad/chrome-sandbox is owned by root and has mode 4755.
[255:0502/110700.642979:ERROR:content/app/content_main_runner_impl.cc:432] Failed to initialize cpuinfo
Did not find version 2026.1 in the output of the command /nix/store/ldmr899lwinc33jxdjf18b7fj5wffvxd-mullvad-vpn-2026.1/bin/mullvad-vpn --help
[258:0502/110701.645424:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:166] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I&#x27;m aborting now. You need to make sure that {{storeDir}}/share/mullvad/chrome-sandbox is owned by root and has mode 4755.
[266:0502/110701.669503:ERROR:content/app/content_main_runner_impl.cc:432] Failed to initialize cpuinfo</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
