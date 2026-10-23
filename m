From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-buildx: 0.35.0 -> 0.38.0
Date: Fri, 23 Oct 2026 17:10:32 +0000
Message-ID: <547213.c6370467947@nixpkgs.nixlore.dev>
In-Reply-To: <547213@nixpkgs.nixlore.dev>
References: <547213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547213#issuecomment-6370467947
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 547213`
Commit: [`4f69b1be6ee9211d77d7de6d960d530bb7e1d5bd`](https://github.com/NixOS/nixpkgs/commit/4f69b1be6ee9211d77d7de6d960d530bb7e1d5bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4f69b1be6ee9211d77d7de6d960d530bb7e1d5bd..pull/547213/head))
Merge: [`c02796553cbe08a3c92248688a2f0e5062d873ad`](https://github.com/NixOS/nixpkgs/commit/c02796553cbe08a3c92248688a2f0e5062d873ad)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39989700162/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4x95snpz4jgk8bzlcxpwcf4x10zkwxmi-python3.13-jupyter-repo2docker-2025.12.0 \
  /nix/store/nmprh5v76b6fd6c3jh1jdq8az997kaaz-wrkflw-0.8.0 \
  /nix/store/lk9xzi8yjhiyqmirx8dxml8wxs8cc06r-docker-sbom-0.7.0 \
  /nix/store/f418n9bn6x2dlvfds79hyv5rq3zq3167-docker-29.9.1 \
  /nix/store/7dhfqdqw7l2nfbl76kwm6m3c05rcs688-pipework-2017-08-22 \
  /nix/store/jhhq0wk2q46va9kgiyy0zhszx13alr8f-docker-language-server-0.20.1 \
  /nix/store/wm1mi7dwgp3p6dfcrz2793ywk6mja3vv-devcontainer-0.89.0 \
  /nix/store/20098ka8bhhx6hc3qssnarn38h6855d2-copacetic-0.14.2 \
  /nix/store/ld0ai217bg1fj7m30l0iwp3b8g124pfn-docker-25.0.16 \
  /nix/store/av9mw3d1ddrlhpk2d1ivlcvhxjiyhr0v-airlift-0.4.0 \
  /nix/store/5baqcy2m9n34pi65xzcdj7bnh339fcp6-python3.14-jupyter-repo2docker-2025.12.0 \
  /nix/store/syxw7hrlppawccra95qz1gplnagisvy0-colima-0.10.3 \
  /nix/store/pkq62rf8l79bxk0mvhy3z7mkpalna8ph-docker-gc-0.1.0-unstable-2015-10-05 \
  /nix/store/8fnc1rpwhi094s6pyg8hyhhzl2jpqlbz-docker-29.9.1 \
  /nix/store/w7y5fxr87j50j3qwbw4cmha3zxmsmis4-python3.14-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/gxx52lh5mabvnxn8f8j9pjkqb04k4wg3-fn-0.6.70 \
  /nix/store/sqs1l4sphibkjygl4mvk0d97kh2ckcmc-clickable-8.10.0-dist \
  /nix/store/w3ckjbf8wykmjr1m1kjdxfm69dybpvf7-charliecloud-0.38 \
  /nix/store/dz7z30q7z4yhirr3s6hly7dzg33cxnv0-ddev-1.25.4 \
  /nix/store/4hh59nrvkijq4rw0r5npnidhh0pc7wdn-gefyra-2.5.6 \
  /nix/store/z280rbhil8lcsi2xml6xfjwr8nzd79cr-docker-vackup-0-unstable-2025-12-02 \
  /nix/store/blf56q8h5w5p9asns4809353xfrh8px5-python3.13-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/fxxxb34ni8q76w66qvh6g6qbi8khnd80-clickable-8.10.0 \
  /nix/store/57dpfsmv13cxanc8mbxbkxsgswgsq27l-docker-buildx-0.38.0 \
  /nix/store/ajhsa64skn788p2ssai2nz3g0gh772zq-airlift-0.4.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/azm389xj1fvgq5v2j9zjgyyi0431x02a-python3.14-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/byh6b7jd2wx7faa1cdwhz0521qr2110d-docker-vackup-0-unstable-2025-12-02 \
  /nix/store/i36knkvac1s3cmlz75lsgspslbvbfcm3-docker-language-server-0.20.1 \
  /nix/store/36xpjxnx8pnxqy9wkpkrgp2pvzhvbnin-colima-0.10.3 \
  /nix/store/w1mxdbs7hwhci5fw3igfmqx1d34xhdzl-copacetic-0.14.2 \
  /nix/store/40sh9igkh1k2si0kbq8dwrpxw434x26a-docker-29.9.1 \
  /nix/store/6m3fsjlidxbf56vhbqsdw6mcvlj39qb8-python3.13-jupyter-repo2docker-2025.12.0 \
  /nix/store/63b0y1brk2fhbvk23i98dy0fgipmlrrv-pipework-2017-08-22 \
  /nix/store/f4y30n9vdd79jhv4mhnp4jmhni24s57b-fn-0.6.70 \
  /nix/store/gf4hqmmk7l082vzz68d44jxcvkhvcbkv-docker-sbom-0.7.0 \
  /nix/store/qq5bzd65k16g937gs2bhq5azrrckf1zc-devcontainer-0.89.0 \
  /nix/store/7rwmv2nrcv8w4acaliv5g51d2qyjyd2c-airlift-0.4.0 \
  /nix/store/lyjb2p3mk18fhnb9fbcp8zih7gq3vs8k-docker-25.0.16 \
  /nix/store/93xig5qj17lq61x7zbxpw0yidf018pp6-clickable-8.10.0-dist \
  /nix/store/va4jkpqxhnmwbixkm94y1y30has7msvd-python3.14-jupyter-repo2docker-2025.12.0 \
  /nix/store/abpslzikh33vk0ylf4qvh40y91y0yk1a-python3.13-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/4sc4gr73cw8bri7wzgzykvzwjs7b4f7w-clickable-8.10.0 \
  /nix/store/xma21z7w9r1bfnzgpa6ngpj59n97j5c8-ddev-1.25.4 \
  /nix/store/a0ajva0jh3rbyg7z53rnf6j2qwb3syrs-docker-29.9.1 \
  /nix/store/dva25wlkl171jj12ggvrqzcbn9kgj8sa-wrkflw-0.8.0 \
  /nix/store/1vyphsd01igxd2lylzd3kndapqrxykcp-docker-gc-0.1.0-unstable-2015-10-05 \
  /nix/store/c3vln6jqdh7rd4ypwx62ka1451jwhavd-charliecloud-0.38 \
  /nix/store/wvdzr4n47y7fpqxyg05si48w5cm7rr06-airlift-0.4.0-dist \
  /nix/store/zrxymskrgrm5sim98b7k2v9x3xpnwi7d-gefyra-2.5.6 \
  /nix/store/x61f9fqxdyv2xj3fqfidxgja68ivbcvi-docker-buildx-0.38.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kb467w7caw2xlr9w5w0qrwf6kjrz5rrc-docker-29.9.1 \
  /nix/store/5c1kl1nav0w5znhs8lml734wwb09b59r-docker-vackup-0-unstable-2025-12-02 \
  /nix/store/7zirwp9id4skc5x3nm0gszwqwf047l0l-docker-language-server-0.20.1 \
  /nix/store/3ww9sz2l1zm7w8m7pa0f6c3wx7x0824f-airlift-0.4.0-dist \
  /nix/store/ckrf30iscaphbaq6xi7159axkrdwlf0k-airlift-0.4.0 \
  /nix/store/wsn1924w0scqmpcr6wf2vdwg82z2s59c-python3.14-jupyter-repo2docker-2025.12.0 \
  /nix/store/vn1d4g9w2ljx2yxrbkvmb3czv6d791wq-python3.14-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/7mji88162scrhm5h45h5npg915hw9vh8-docker-sbom-0.7.0 \
  /nix/store/r85d8xj15fjb4svq5z8vdk77l5r9vc7r-copacetic-0.14.2 \
  /nix/store/6nzsrzib6h1ja5yi94nbc99gy2c83nqk-docker-gc-0.1.0-unstable-2015-10-05 \
  /nix/store/vhqdbm2lz2j0l90d5346h58ffndl5a9y-ddev-1.25.4 \
  /nix/store/jzfmdiibln60zd3pjl3j6kilf9y1iyqv-docker-25.0.16 \
  /nix/store/rm4fpb2cn4brvnvnny2bjgjv03p870bw-colima-0.10.3 \
  /nix/store/1j67r15c67bcl97zb54mxsr0m9fc2lyh-docker-buildx-0.38.0 \
  /nix/store/hgfbdnd7cwk6y62fmbkcmrs250la3s8w-python3.13-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/hdnd2l1ngk0bfns535sr6a0a7kkah1nj-python3.13-jupyter-repo2docker-2025.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 21 packages built:

- airlift
- charliecloud
- copacetic
- ddev
- clickable
- docker (docker_29)
- docker-buildx
- docker-client
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- fn-cli
- gefyra
- pipework
- devcontainer
- python314Packages.jupyter-repo2docker
- wrkflw
- python313Packages.jupyter-repo2docker
- colima

---
### `aarch64-linux`

  :white_check_mark: 21 packages built:

- charliecloud
- airlift
- copacetic
- ddev
- clickable
- docker (docker_29)
- docker-buildx
- docker-client
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- fn-cli
- gefyra
- pipework
- devcontainer
- python314Packages.jupyter-repo2docker
- wrkflw
- python313Packages.jupyter-repo2docker
- colima

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- clickable
- devcontainer
- fn-cli
- wrkflw

  :white_check_mark: 13 packages built:

- airlift
- colima
- copacetic
- ddev
- docker (docker-client, docker_29)
- docker-buildx
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- python313Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker
