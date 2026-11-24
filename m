From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 29.9.3 -> 29.10.1
Date: Tue, 24 Nov 2026 06:50:08 +0000
Message-ID: <592116.c7124339304@nixpkgs.nixlore.dev>
In-Reply-To: <592116@nixpkgs.nixlore.dev>
References: <592116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592116#issuecomment-7124339304
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592116`
Commit: [`e89cbce31d33c8ccbc66ef70d153f0dd94794242`](https://github.com/NixOS/nixpkgs/commit/e89cbce31d33c8ccbc66ef70d153f0dd94794242) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e89cbce31d33c8ccbc66ef70d153f0dd94794242..pull/592116/head))
Merge: [`f7ef783f5380885638c5eed797928efb1a677510`](https://github.com/NixOS/nixpkgs/commit/f7ef783f5380885638c5eed797928efb1a677510)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45339684071/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vzdj93w5gilpws48bx20ngwy20p5n139-python3.13-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/g8dmf0rfdj9dijfzx70a3hbjs9kb59hr-docker-29.10.0 \
  /nix/store/kdxrq3413x26sn98kv8xlf55pmb5dh32-docker-language-server-0.20.1 \
  /nix/store/wfgp87d6zw1v93b1cn91rwpcqgwsy1by-python3.13-jupyter-repo2docker-2025.12.0 \
  /nix/store/d6i2mjpyngsfv501f9ng7jkrr2kf0b90-fn-0.6.70 \
  /nix/store/2163nkp20n82ikwdyggs7xr2f0dwcprx-docker-29.10.0 \
  /nix/store/05m48q1nbgq99z5v9p6626mhsgnml6yj-clickable-8.10.0 \
  /nix/store/w9rj2dnja1kmngl04ylz16sqgbmkqi1b-clickable-8.10.0-dist \
  /nix/store/nfzqzlzdsb42njr7c2a4in00llh4qmwx-charliecloud-0.38 \
  /nix/store/pr3f9s3qmikr5xvxm8qwxpgw7r5lrbjg-copacetic-0.14.2 \
  /nix/store/k3jkqsikc3nrbx3p0jb5mhscas9skm48-docker-vackup-0-unstable-2025-12-02 \
  /nix/store/wissxc4gc6hldjimxxi9x5av7xiy0ckn-gefyra-2.5.7 \
  /nix/store/rsy6yq3x56hiwzxhnbqabhkcxm06x3xc-tarsum-29.10.0 \
  /nix/store/qcv7wdh7zsyzb9g6m668pn4k62br51c5-pipework-2017-08-22 \
  /nix/store/5li27lky647b17lslkczlf63vy8axf9n-devcontainer-0.90.0 \
  /nix/store/nxwr92ibj9bpr59fbcrxcwapqh6wgfn3-airlift-0.4.0-dist \
  /nix/store/gyqf67rcrdll2bgw1g2maixxxf3p66yz-docker-sbom-0.7.0 \
  /nix/store/b5f0p4jzzm6ac6b4m0fnzc6fkwcdj44z-colima-0.10.3 \
  /nix/store/v6kcha1s726alf4940qni5x52zmycb21-docker-gc-0.1.0-unstable-2015-10-05 \
  /nix/store/cwyn3cfidzl2dx2k0alzn1dqvv7zbf4w-airlift-0.4.0 \
  /nix/store/k3p044vx3kqc2fr4gqshifk1zy04pxsd-python3.14-jupyter-repo2docker-2025.12.0 \
  /nix/store/6g17ky9zhic959m0y79qgs8mzgi8wdsm-wrkflw-0.8.0 \
  /nix/store/h1x84fznbd6y2ci6gr6ra70w4ca3xjpk-python3.14-jupyter-repo2docker-2025.12.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6a12xghyvhlk04hh299pvxciw94cslib-tarsum-29.10.0 \
  /nix/store/xb50wc5gi5pcazv76rd4l3n03wzkn9br-gefyra-2.5.7 \
  /nix/store/55zzj32yd35bmsjihidrmagn04zpqy6h-python3.14-jupyter-repo2docker-2025.12.0 \
  /nix/store/cs2lngbgx7lrkcma7sv4sx3qfvvc1nzn-copacetic-0.14.2 \
  /nix/store/i4jzx4ry95bwbwx11yw3y6264wj76yn9-clickable-8.10.0 \
  /nix/store/8hwwxysyims6zh44y9licgp42j6c0aa4-clickable-8.10.0-dist \
  /nix/store/7p463r1srssp31hgkyz8c5gh1a8dj6lr-airlift-0.4.0-dist \
  /nix/store/mvxd4jrv1sk39w0qrx6k51lniyhr3qgd-charliecloud-0.38 \
  /nix/store/617fyz6xkn43l71xzpkrn22ah0r42pcg-docker-sbom-0.7.0 \
  /nix/store/xhsf7381nw83k4nld03g0dpj8y94imga-docker-vackup-0-unstable-2025-12-02 \
  /nix/store/yklhgwshqan9chgv1hlqc3cvrnhn4j55-airlift-0.4.0 \
  /nix/store/8b61zshhhbpgwi8l36jbgi0g90yrzy99-python3.13-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/i54ja9d6lncriqaf0h9cfjkk39pnsqhj-python3.14-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/bi3wpyvvir9k63nbzc2g7w8p6rs74xiw-python3.13-jupyter-repo2docker-2025.12.0 \
  /nix/store/rcz4bihb97jni7fj10xwq68sbccljjs0-devcontainer-0.90.0 \
  /nix/store/21xvf5gaanv0kjdpf8ikq0xh5bbwwmq7-pipework-2017-08-22 \
  /nix/store/yvfsxdki0m4prbkx90fqi8mhwfzf13f7-docker-gc-0.1.0-unstable-2015-10-05 \
  /nix/store/2kq0ysaij4wwkrnmxw9fxypw9nvkgnfv-docker-language-server-0.20.1 \
  /nix/store/ws2i46fg54hbs1jiwx2ngp9b9d98babr-colima-0.10.3 \
  /nix/store/0abd6dzsm5q45jc3vkcz6j9ngfshvaj3-docker-29.10.0 \
  /nix/store/77zmbxpnvbya3nwb3jin5w6gqbk9p33l-wrkflw-0.8.0 \
  /nix/store/b9l67snanvhyz27h139lwi1y0dkvw8ia-fn-0.6.70 \
  /nix/store/lq2q5kqagzskjsk08gsgfz3fgwk2vm30-docker-29.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dd2k6fkl7l76w20jm6l0k8h02pl21rgc-docker-29.10.0 \
  /nix/store/llxjcc42miiwvvmx7p23p3d8iafwn7mj-docker-vackup-0-unstable-2025-12-02 \
  /nix/store/hqk8bncihvip1a79jk3l74gbgsxf32zg-tarsum-29.10.0 \
  /nix/store/4xc8iglz83s63ymgwix06gwm0pcj1phy-airlift-0.4.0-dist \
  /nix/store/gy7ivnqcyfrd31dl53mil90hyysl4vps-fn-0.6.70 \
  /nix/store/adna1mi7njsqdm71ahcjqiab6h605bc3-airlift-0.4.0 \
  /nix/store/qcwbxaxqr1avh44vy6pa18mv4jv0wcin-docker-sbom-0.7.0 \
  /nix/store/sjgvvm7nldl4gzlz819rhcspjwh3cwl8-clickable-8.10.0-dist \
  /nix/store/0z9lrvmbwznly4kg4mwb3zqvv895zqsz-clickable-8.10.0 \
  /nix/store/1lfavcz25fkh7cnrlc7frgpi0brbm4b2-colima-0.10.3 \
  /nix/store/23hghyg68qh6df7z91m2l8lv9mqlsmf6-python3.13-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/2aqwnhxj1fj0595r13zdd39zrfgfgr3d-python3.13-jupyter-repo2docker-2025.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 19 packages built:

- charliecloud
- airlift
- copacetic
- clickable
- docker (docker_29)
- docker-client
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- fn-cli
- gefyra
- pipework
- devcontainer
- python314Packages.jupyter-repo2docker
- tarsum
- wrkflw
- python313Packages.jupyter-repo2docker
- colima

---
### `aarch64-linux`

  :white_check_mark: 19 packages built:

- charliecloud
- airlift
- copacetic
- clickable
- docker (docker_29)
- docker-client
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- fn-cli
- gefyra
- pipework
- devcontainer
- python313Packages.jupyter-repo2docker
- tarsum
- wrkflw
- python314Packages.jupyter-repo2docker
- colima

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- copacetic
- devcontainer
- docker-gc
- docker-language-server
- python314Packages.jupyter-repo2docker
- wrkflw

  :white_check_mark: 9 packages built:

- airlift
- clickable
- colima
- docker (docker-client, docker_29)
- docker-sbom
- docker-vackup
- fn-cli
- python313Packages.jupyter-repo2docker
- tarsum
