From: "tsonte" <tsonte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build fauilure due to url error
Date: Mon, 01 Jun 2026 22:53:59 +0000
Message-ID: <526915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526915
X-GitHub-Login: tsonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

https://github.com/user-attachments/assets/c7c4fe24-f357-4c45-8f87-9b35431cdfb2

I got this error during rebuild. so I'd like your help

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/a69n6rmyasa1f35ax5wxnw7cy1h8m12x-fix-segfault-on-linux.patch.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/3daj302dcnmywxrykb7gzgjfd9fcdf3b-fix-segfault-on-linux.patch
       Last 17 log lines:
       > structuredAttrs is enabled
       >
       > trying https://github.com/VCVRack/Rack/pull/1944.patch
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0           00:01              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download fix-segfault-on-linux.patch from any mirror
       For full logs, run:
         nix log /nix/store/a69n6rmyasa1f35ax5wxnw7cy1h8m12x-fix-segfault-on-linux.patch.drv
error: Cannot build '/nix/store/x125src2f0pw5bcxwr7jdi9rdd6qd3yv-vcv-rack-2.6.6.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lggl8yii0wgchw4a45agvxrildf8316r-vcv-rack-2.6.6
error: Build failed due to failed dependency
error: Cannot build '/nix/store/1qmgvs34pgnmy2zlmhv05anb31bz7gy2-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7dc78g5j2rh7f5ixnkc1bafqv859skrr-system-path
warning: unable to download 'https://cache.nixos.org/nar/1dwivxwfr3nm50gb83vvarjagafvlr42sljvhrjkpxxi8blwi1fp.nar.xz': HTTP error 200 (curl error: Failure when receiving data from the peer); retrying from offset 25884287 in 332 ms (attempt 1/5)
warning: unable to download 'https://cache.nixos.org/nar/1gy71jh88d4w5zb84g9j5ifhhxx71zn0a741ixx6jibsfcjn9sdi.nar.xz': HTTP error 200 (curl error: Failed sending data to the peer); retrying from offset 25768328 in 342 ms (attempt 1/5)
warning: unable to download 'https://cache.nixos.org/nar/1cnw5llnv7cycj3dy8rirnnvh15zzm5bz7rhdyajl4dv93j35swa.nar.xz': HTTP error 200 (curl error: Failed sending data to the peer); retrying from offset 22790144 in 285 ms (attempt 1/5)
warning: unable to download 'https://cache.nixos.org/nar/0lj72ks8ap22zjhxz6zhz74cg9h24s69ppcya22g1nxjfx77k1sd.nar.xz': HTTP error 200 (curl error: Failed sending data to the peer); retrying from offset 23068672 in 264 ms (attempt 1/5)
warning: unable to download 'https://cache.nixos.org/nar/0nrxbgqx4qjp24q6d4qlxd9hwkdvdscqbf7z9lxy5jgn9rskqh78.nar.xz': HTTP error 200 (curl error: Failed sending data to the peer); retrying from offset 19001230 in 254 ms (attempt 1/5)
warning: unable to download 'https://cache.nixos.org/nar/0c6y0v59z9qdw8cq6mqmxn3l2l689zyxi9874g52xc7jw6bi4dmj.nar.xz': HTTP error 200 (curl error: Failed sending data to the peer); retrying from offset 14349641 in 335 ms (attempt 1/5)
warning: unable to download 'https://cache.nixos.org/nar/0izg6nnh9nn96j9ipy5vjlapwmdy35w2ismmw6gr7xcmbrx58h1d.nar.xz': HTTP error 200 (curl error: Failed sending data to the peer); retrying from offset 13900754 in 327 ms (attempt 1/5)
warning: unable to download 'https://cache.nixos.org/nar/0s2iqrxnz643r4l6653l2clk782hw6h240z56hnn6ijkhgs64xvc.nar.xz': HTTP error 200 (curl error: Failed sending data to the peer); retrying from offset 11646053 in 281 ms (attempt 1/5)
warning: unable to download 'https://cache.nixos.org/nar/0pwala3fqnvqrzgngxd64k5ncp5084s4p24dcv85ardn1ih6d8kc.nar.xz': HTTP error 200 (curl error: Failed sending data to the peer); retrying from offset 10955684 in 273 ms (attempt 1/5)
warning: unable to download 'https://cache.nixos.org/nar/1cq1sww0fnv3g7ygjjd4hbdhxh0dfzq1dgnh675wsp9vawwzfrw5.nar.xz': HTTP error 200 (curl error: Failed sending data to the peer); retrying from offset 9419568 in 254 ms (attempt 1/5)
warning: unable to download 'https://cache.nixos.org/nar/03ishvb5nap1glnqwkk5l94ihw9pfc6ml1wdx5j95ffcp6raxjvy.nar.xz': HTTP error 200 (curl error: Failed sending data to the peer); retrying from offset 8978432 in 260 ms (attempt 1/5)
warning: unable to download 'https://cache.nixos.org/nar/159qisifpmscfm5vk2g5g2asalf6jj37f85xdn3aqjh6zvrj33p9.nar.xz': HTTP error 200 (curl error: Failed sending data to the peer); retrying from offset 8173206 in 264 ms (attempt 1/5)
warning: unable to download 'https://cache.nixos.org/nar/02dhj9h1szcwzywqhjj2r018y0x5mdfwl6hxrc3rmxrzlss68vws.nar.xz': HTTP error 200 (curl error: Failed sending data to the peer); retrying from offset 1622016 in 324 ms (attempt 1/5)
error: Build failed due to failed dependency
error: Cannot build '/nix/store/mgsvgflvypncgh87bnzvv916vnn1rzva-X-Restart-Triggers-polkit.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/36flaliaypiba0l7h647z475wazy0bm1-X-Restart-Triggers-polkit
error: Cannot build '/nix/store/armbd6hxdqbi78ikb6gy86jvqbnvszr8-dbus-1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9w74aix6y1g5xlms0hsbjr6n3pyn8qc5-dbus-1
error: Cannot build '/nix/store/vd9inrx87v0z4q5bs61klycnyim6kgs3-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6zq9xmkhvbdj5djpnm069aw18z6x59sd-etc
error: Cannot build '/nix/store/qsiihs9yzvgpd9qmbjwxy4jyd9gs5c5a-nixos-system-borealis-26.11.20260531.331800d.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/g8mpm91vr2x1kdffzf5q216mgg7690sx-nixos-system-borealis-26.11.20260531.331800d
error: Cannot build '/nix/store/bzsv113c861dxv3zm059k2j866qzg3md-unit-accounts-daemon.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9idvlrhs9idh6pv2f9km2dxvxrfb3h17-unit-accounts-daemon.service
error: Build failed due to failed dependency
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."tsonte".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata

hese 8 paths will be fetched (1.3 MiB download, 14.9 MiB unpacked):
  /nix/store/mbyy19mdwnfvfwmdi0gqgggx0njvpl1w-binutils-wrapper-2.46
  /nix/store/kyz3mm5snbb8998kbkm28jps1phk9509-file-5.47
  /nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0
  /nix/store/zmvllxxx62iys7vpyg020rni3v29bcxi-gnu-config-2024-01-01
  /nix/store/vlq7nnw39j7rwk0pp68w1fcwzpxahm9h-gnumake-4.4.1
  /nix/store/k5akwnrn9x2afaj2va7g4a2zpdim8l43-gnutar-1.35
  /nix/store/jci7gw90lh2vdjaxkb6pzf9xp4v08wzs-stdenv-linux
  /nix/store/xknj6c33cc197s60ry0i69vdkmaizrs1-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/zmvllxxx62iys7vpyg020rni3v29bcxi-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/kyz3mm5snbb8998kbkm28jps1phk9509-file-5.47' from 'https://cache.nixos.org'...
copying path '/nix/store/vlq7nnw39j7rwk0pp68w1fcwzpxahm9h-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/k5akwnrn9x2afaj2va7g4a2zpdim8l43-gnutar-1.35' from 'https://cache.nixos.org'...
copying path '/nix/store/mbyy19mdwnfvfwmdi0gqgggx0njvpl1w-binutils-wrapper-2.46' from 'https://cache.nixos.org'...
copying path '/nix/store/xknj6c33cc197s60ry0i69vdkmaizrs1-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/jci7gw90lh2vdjaxkb6pzf9xp4v08wzs-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.20260523.64c08a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/81sr43harc753claf8bzyv3mrnjzq652-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/526915
