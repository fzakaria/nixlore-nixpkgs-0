From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-26.05] docker-compose: {5.4.0 -> 5.6.1,move to by-name,cleanup}
Date: Tue, 03 Nov 2026 01:33:06 +0000
Message-ID: <582230.c6593058640@nixpkgs.nixlore.dev>
In-Reply-To: <582230@nixpkgs.nixlore.dev>
References: <582230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582230#issuecomment-6593058640
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b97195b`](https://github.com/Defelo/nixpkgs-review-gha/commit/b97195bc0662f940a3114d15a5f177bbe093cc0e))

Command: `nixpkgs-review pr 582230`
Commit: [`278bb07ff7e6dde49791247cbaf7f40da5146f9c`](https://github.com/NixOS/nixpkgs/commit/278bb07ff7e6dde49791247cbaf7f40da5146f9c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/278bb07ff7e6dde49791247cbaf7f40da5146f9c..pull/582230/head))
Merge: [`a5c0a063d2f6cc024b583beabdbf3acb6428cc3a`](https://github.com/NixOS/nixpkgs/commit/a5c0a063d2f6cc024b583beabdbf3acb6428cc3a)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41557647229/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/qag05fdxzghvdaz81ds3c77dr1ffvcqr-python3.13-jupyter-repo2docker-2025.12.0 \
  /nix/store/nri6x8ckaw9hf44dy1ahv9jmkihc40hh-python3.13-langgraph-cli-0.4.26 \
  /nix/store/blp93fdwfq7i30ar0ba4iyhaz6shjc89-fn-0.6.56 \
  /nix/store/zqjjk0w0pa9bskr96d78ckyprb2w0wdz-docker-sbom-0.6.1 \
  /nix/store/2ygbpbriwpy72drpilw1zb59hkawy3sp-pipework-2017-08-22 \
  /nix/store/v94m0rar5agr5r6b0086j3qwk6h4hq0d-python3.14-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/6i05j17apc9k5gk2vyw2y0hj5rddq9hp-docker-25.0.16 \
  /nix/store/bi81d8b8zrbpjhkwpv4k139ngkavrk80-winboat-0.9.0 \
  /nix/store/5rvmyms8906nyskyaax2gap6ghdi2ri0-docker-compose-5.6.1 \
  /nix/store/nissyccnyl30f4j386215y73bmf04wfp-docker-vackup-0-unstable-2025-12-02 \
  /nix/store/3mzqrbd3xbw87i0j0677hv17js91n62w-arion-0.2.2.0-data \
  /nix/store/xyn5yxlcw47r241cxy9q5a5h97iw0yn2-python3.14-langgraph-cli-0.4.26-dist \
  /nix/store/qw40ad7kbk6qv6zg8abb71a7x20vcvqf-python3.14-jupyter-repo2docker-2025.12.0 \
  /nix/store/gslk1srjmirk14mz0z1gv4yhpvri5ngr-python3.13-langgraph-cli-0.4.26-dist \
  /nix/store/xrziwf9qdq1yckg1ajy3w7kvikjfv5yj-docker-29.9.2 \
  /nix/store/lqz78pa9va6p1cj7cnbvgc45ywqswjl7-docker-language-server-0.20.1 \
  /nix/store/pm6483gsyd89i3izqj2dszmcjj4gjmxr-docker-gc-unstable-2015-10-5 \
  /nix/store/x6b7n9nk37gycz49cgkf956jfba2q2p1-copacetic-0.14.1 \
  /nix/store/kdfmmdmmnhd3gm0kxfqf43pjgsxwgkva-airlift-0.4.0-dist \
  /nix/store/rpbyl407vdq0x41lwdnswavx9x66qrb9-clickable-8.8.0-dist \
  /nix/store/k49hk0r10hds2bf6k90g4gc8ml9w1l8j-gefyra-2.4.3 \
  /nix/store/wvqmm1c2z4fk8gv29hj3n7ddd374nkcd-wrkflw-0.8.0 \
  /nix/store/x74zyljkhkk6k0x76hp8f246v6s74f7i-clickable-8.8.0 \
  /nix/store/xqkh00ivns31wizdhrxjjmqqs1w3ybr7-devcontainer-0.87.0 \
  /nix/store/1kz2i36hkq4rscp5iwl92r3dj8wbzd3l-arion-0.2.2.0 \
  /nix/store/l2w3kdh16zarsr2nslgrimcxywq2lv38-docker-29.9.2 \
  /nix/store/qbg25c60525p4b2wwq4qiychn1qzw17d-python3.14-langgraph-cli-0.4.26 \
  /nix/store/1gilzfndw7d32rip9zp8qwyv4x67plr6-python3.13-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/2y9scdk8jqrpp0m17slhb09lpdcmijyg-charliecloud-0.38 \
  /nix/store/1gwzr8xvllbf81rjm84chmdwfiimjfyl-airlift-0.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/wlpbbid7qs75fl50s3rf1im66n4dridc-clickable-8.8.0-dist \
  /nix/store/h597m6128kd82agmdw2f334fiby4yg6z-docker-29.9.2 \
  /nix/store/533rpj91f24c89xbl4347lqqq97npvsg-python3.13-langgraph-cli-0.4.26 \
  /nix/store/c4gqi60lbs8nf23ym97mihv5jln80hyk-clickable-8.8.0 \
  /nix/store/h2p7lbmg0j8yjg1fqbpi1j9b90niv5bi-python3.14-jupyter-repo2docker-2025.12.0 \
  /nix/store/1s94y6qdyjgawss4sr18cnsvcclimm0x-devcontainer-0.87.0 \
  /nix/store/anfwzdmzm5n78lsydfan9jaxk7ja4dx3-docker-vackup-0-unstable-2025-12-02 \
  /nix/store/dpaxwzjb5d11d1b9zdkrvakch1r6vfy5-docker-language-server-0.20.1 \
  /nix/store/z76i24xckjj73b9m45bbd4m8p4cgqsmj-airlift-0.4.0 \
  /nix/store/3hq8p7nnhrd8hrwpxxvd9h3g8par71qf-python3.14-langgraph-cli-0.4.26-dist \
  /nix/store/d2km6lzf9xbrbc84p4p8srgsra4j60ma-fn-0.6.56 \
  /nix/store/32w8k3dfz8lpni6hrlsa0d4zp1r205sk-python3.13-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/dgh4b0gij6j0kphry5ssdrrr1nipc8zx-charliecloud-0.38 \
  /nix/store/dv0nqlbyqwln3bfh9pq9fkybfpvrj9xl-python3.14-langgraph-cli-0.4.26 \
  /nix/store/vh69h1sa2kshaxzxck8nzx26z4k9k6pn-arion-0.2.2.0-data \
  /nix/store/9kf3k9w1m5ncs4rahgb34bvnrd7zgfml-python3.13-langgraph-cli-0.4.26-dist \
  /nix/store/64zsivanaihjdq8nwr1aafrdm5xc1nm9-docker-25.0.16 \
  /nix/store/x71b2dil3i16nxmldv2d546v4c3if8zf-python3.13-jupyter-repo2docker-2025.12.0 \
  /nix/store/hzb9iqjapaq09mqdw0gly2034aid864q-arion-0.2.2.0 \
  /nix/store/iy1lc79gsmlwqnql3b016h7s2ghwiqs5-airlift-0.4.0-dist \
  /nix/store/5sncc0hia3f5f4gff0f1yj1zywvbg4qf-python3.14-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/h5bnw9kb73g0n0kihwj98l7zziybjiqj-docker-sbom-0.6.1 \
  /nix/store/fah4zdj60nwdqxlpj0bp6jmw9f041v71-docker-29.9.2 \
  /nix/store/9k6ijmsrwaj1vpwm8m9pa6k6nisa9442-docker-gc-unstable-2015-10-5 \
  /nix/store/6sc8d8ajgzs90dpvw0fqazbz39gbjvav-copacetic-0.14.1 \
  /nix/store/2crnhksckw2xyb6nbrpcppjyfvrac86h-docker-compose-5.6.1 \
  /nix/store/xgz0d82z15a5fp0zk7y1lv2rwn4dc5ay-pipework-2017-08-22 \
  /nix/store/smdr1bgvjwbqhczvci0zagyrxy0wq3mc-gefyra-2.4.3 \
  /nix/store/qll3bp3g9yvfl385ji8x9pzwjpbsfxjg-wrkflw-0.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 23 packages built:

- arion
- charliecloud
- copacetic
- airlift
- docker (docker_29)
- docker-client
- docker-compose
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- fn-cli
- gefyra
- devcontainer
- pipework
- python313Packages.jupyter-repo2docker
- clickable
- python314Packages.jupyter-repo2docker
- python314Packages.langgraph-cli
- langgraph-cli (python313Packages.langgraph-cli)
- wrkflw
- winboat

---
### `aarch64-linux`

  :white_check_mark: 22 packages built:

- arion
- airlift
- copacetic
- charliecloud
- docker (docker_29)
- docker-client
- docker-compose
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- fn-cli
- gefyra
- devcontainer
- clickable
- pipework
- python313Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker
- langgraph-cli (python313Packages.langgraph-cli)
- wrkflw
- python314Packages.langgraph-cli
