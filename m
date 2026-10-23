From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apprise: 1.13.0 -> 2.1.0
Date: Fri, 23 Oct 2026 08:19:25 +0000
Message-ID: <554791.c6360641266@nixpkgs.nixlore.dev>
In-Reply-To: <554791@nixpkgs.nixlore.dev>
References: <554791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554791#issuecomment-6360641266
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554791`
Commit: [`536a7d901ec0f953f1dd8db44e70edd12f2aaeca`](https://github.com/NixOS/nixpkgs/commit/536a7d901ec0f953f1dd8db44e70edd12f2aaeca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/536a7d901ec0f953f1dd8db44e70edd12f2aaeca..pull/554791/head))
Merge: [`c3d54ce523d5580a6a8c67565b60a1ba61f35baa`](https://github.com/NixOS/nixpkgs/commit/c3d54ce523d5580a6a8c67565b60a1ba61f35baa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39921341287/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n12jqcxfl4dkpfzrm3q4lg1m7cb3argk-shelfmark-1.4.0 \
  /nix/store/bcv8cgy4m2cfw7iv129lznx7dpk8bydh-pinchflat-2025.9.26 \
  /nix/store/y4fnyhjchz1my2fdahfkl0ff0czi7q95-python3.13-apprise-2.0.1 \
  /nix/store/bx110b7cz49cpmwr7s31ldsf941dqnn4-healthchecks-4.4 \
  /nix/store/9x0xj7mxbkiwgcv010sypgmny2lbk0cf-borgmatic-2.1.7 \
  /nix/store/m20wm7zxq5a46gwab6lzl33a18qs5qkz-borgmatic-2.1.7-dist \
  /nix/store/0qcsbn89hm32wwsch9fwh8lxgp6ll8ch-python3.14-apprise-2.0.1-dist \
  /nix/store/0vnawp445skyayi1pr8s5lna1599l7ic-python3.14-apprise-2.0.1 \
  /nix/store/x36r4vadxi74m1c82hnjq349fm1qy2kn-prometheus-borgmatic-exporter-0.6.1-dist \
  /nix/store/42w157hh2imf4xgwws1651jcnrdf7cx1-python3.14-apprise-2.0.1 \
  /nix/store/nm6fc3dic70dc9scglnzdjy6nbxh32i6-changedetection-io-0.53.6 \
  /nix/store/kfrcxrs25rgnvbyiy8326ncxm3hx0ph8-nemorosa-0.5.0 \
  /nix/store/5gyw5mrcnrfq5d3hzjixr03idp3z173y-python3.14-apprise-2.0.1-dist \
  /nix/store/l7is2ankcpaix9mpjsahs3mn6pjcw09f-moonraker-0.10.0 \
  /nix/store/7lbm8j0nday9sjjjx0z9q5mkwzg0rz24-python3.13-apprise-2.0.1-dist \
  /nix/store/sjz239id7d6sbcaq8738nh7zp5ih167f-changedetection-io-0.53.6-dist \
  /nix/store/ibzlmf9l71cb2jkx5nrbddrhp67ima2h-homeassistant-test-apprise-2026.10.2 \
  /nix/store/9sx6m1sdzlh3s6yyb8i1zbhnswhvdphb-sabnzbd-5.1.3 \
  /nix/store/ysr2r4pykhdz57v04xm062mly53xcw9j-prometheus-borgmatic-exporter-0.6.1 \
  /nix/store/8pirwb3ipy0xl2x4nixmcwsd9b41pdhi-nemorosa-0.5.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wgap5za060j8rbh3d4bygl0vcm0sb5sf-moonraker-0.10.0 \
  /nix/store/9dm69q7cmzprbak9g6yq7awamsv3mapr-pinchflat-2025.9.26 \
  /nix/store/rz2khangvcr0w2ci954ybf240h3d1yy3-python3.13-apprise-2.0.1-dist \
  /nix/store/bsrx0lmcd4cv4lfpippw83z2f9b6w82p-python3.14-apprise-2.0.1 \
  /nix/store/45j270d1kx079bakbj8m1csmmg816452-python3.14-apprise-2.0.1 \
  /nix/store/zxhifhpprinprqcvs38r1gjgg3sa30ng-borgmatic-2.1.7 \
  /nix/store/sc3n6ssk7grd5w5vd85lfnc84g1yrr4j-borgmatic-2.1.7-dist \
  /nix/store/z7l5nn5i8dng9al1cshm3ypghvgmvvzb-shelfmark-1.4.0 \
  /nix/store/iijd3q386gmipr6lcn5wkbp4l11iykzr-homeassistant-test-apprise-2026.10.2 \
  /nix/store/y8ciappk77sqipg9lbr3pfvrg18m7lvg-python3.14-apprise-2.0.1-dist \
  /nix/store/i1vdkdfl47dbmfq514p1ninvbsyzgkrk-nemorosa-0.5.0 \
  /nix/store/cxbw12gx9w0rgv5lq47hc2xxz0pzv66d-changedetection-io-0.53.6 \
  /nix/store/43cl77bvzarfiqmssh1c7naain8vjs3z-healthchecks-4.4 \
  /nix/store/7ci81cqdali2f3jkf5dzj1xgg8jk52dy-nemorosa-0.5.0-dist \
  /nix/store/kqwyp3xn1wsifri9vj02vm7rvxbjm904-prometheus-borgmatic-exporter-0.6.1 \
  /nix/store/6hd3836yw8c97bz66mr6mrkbycnamj5r-python3.14-apprise-2.0.1-dist \
  /nix/store/hbvgzk5fbnjwp0k6hm2nv77ygsqlmhqz-changedetection-io-0.53.6-dist \
  /nix/store/qi3b0yf94z7pzrw01n9yi337zqzqjzi1-python3.13-apprise-2.0.1 \
  /nix/store/fdzgihlyn8h58gvi4inag35l0aw3wb4x-sabnzbd-5.1.3 \
  /nix/store/i87h2v4xi24p51w7f9xahw1iz4n8fz9y-prometheus-borgmatic-exporter-0.6.1-dist
```
---
### `x86_64-linux`

  :x: 8 packages failed to build:

- mealie
- prefect
- python314Packages.prefect
- tdarr-node
- tdarr-server
- tdarr
- python313Packages.prefect
- unifi-protect-backup

  :white_check_mark: 13 packages built:

- apprise
- healthchecks
- borgmatic
- moonraker
- nemorosa
- pinchflat
- changedetection-io
- prometheus-borgmatic-exporter
- python314Packages.apprise
- python313Packages.apprise
- shelfmark
- sabnzbd
- tests.home-assistant-components.apprise

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- prefect
- python314Packages.prefect
- mealie
- python313Packages.prefect
- tdarr-node
- tdarr
- unifi-protect-backup
- tdarr-server

  :white_check_mark: 13 packages built:

- apprise
- healthchecks
- borgmatic
- moonraker
- nemorosa
- changedetection-io
- prometheus-borgmatic-exporter
- pinchflat
- python313Packages.apprise
- python314Packages.apprise
- sabnzbd
- shelfmark
- tests.home-assistant-components.apprise

---
### `aarch64-darwin` (sandbox = true)

  :x: 16 packages failed to build:

- apprise
- borgmatic
- changedetection-io
- healthchecks
- mealie
- moonraker
- nemorosa
- pinchflat
- prefect
- prometheus-borgmatic-exporter
- python313Packages.apprise
- python313Packages.prefect
- python314Packages.apprise
- python314Packages.prefect
- shelfmark
- unifi-protect-backup
