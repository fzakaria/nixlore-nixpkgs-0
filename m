From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rootlesskit: 2.3.6 -> 3.1.0
Date: Sat, 31 Oct 2026 07:24:00 +0000
Message-ID: <510845.c6540578559@nixpkgs.nixlore.dev>
In-Reply-To: <510845@nixpkgs.nixlore.dev>
References: <510845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510845#issuecomment-6540578559
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 510845`
Commit: [`eeb89ba3bd81695dcf3cad25f2e0d5fb7be6d697`](https://github.com/NixOS/nixpkgs/commit/eeb89ba3bd81695dcf3cad25f2e0d5fb7be6d697) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eeb89ba3bd81695dcf3cad25f2e0d5fb7be6d697..pull/510845/head))
Merge: [`fa9a523337adc72a8e67293eca8961a18585e7e0`](https://github.com/NixOS/nixpkgs/commit/fa9a523337adc72a8e67293eca8961a18585e7e0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41178094933/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/398ri5hpjms93i78pql2zpmyzkpxnnlx-docker-gc-0.1.0-unstable-2015-10-05 \
  /nix/store/zfc39yxxk1y8dv9l2zhcjhskpzf2aqqs-colima-0.10.3 \
  /nix/store/jb6bzr6gkpxxjxp1rpd0jp6hzcf0difk-charliecloud-0.38 \
  /nix/store/va1ydf13fmlj5sbic588d626b0prmbz5-airlift-0.4.0 \
  /nix/store/b453vdkf3zwm692lcgg65n5mbbmwqyi0-wrkflw-0.8.0 \
  /nix/store/kc7ai7sza4vnmj93n5q8si4zn6as3s5y-docker-25.0.16 \
  /nix/store/mw5gbz76yq4fw6ijb71yi8rik7fqmi8z-pipework-2017-08-22 \
  /nix/store/cnr4prfxayq8wjzr4ar7qazzi1m29zsi-docker-language-server-0.20.1 \
  /nix/store/8bzyqcwhnvra5qzycx9ksj3rg6hw96ww-python3.13-jupyter-repo2docker-2025.12.0 \
  /nix/store/xfxmq559gj5dsx71qnp7inlprks8ys77-fn-0.6.70 \
  /nix/store/xd31nsf4gsww5l0si95s7qfn4gp85rpp-docker-29.9.2 \
  /nix/store/d2irvjlj1p0d3wsk1f3jvnqyl8hk0k8i-clickable-8.10.0-dist \
  /nix/store/w6fnl7w37zf5cz6sas1f4zb38737gr7b-python3.13-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/jxac1q5qcml64q3mznblknpfvkx1l4xa-python3.14-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/93smhlcdhz836b7myw0sc88dvi4gxhhf-docker-vackup-0-unstable-2025-12-02 \
  /nix/store/ncbz42zlv3df97x3xa6f3fmqf1ykwwwd-docker-sbom-0.7.0 \
  /nix/store/qx014n760fh5vk7ja86kj5v4yv0nzgd4-gefyra-2.5.6 \
  /nix/store/sy16dxwmn73ghrvdp1252kxnh42nnkz1-airlift-0.4.0-dist \
  /nix/store/1vkzmdl67gj8p7xmp1r366zavbrxxmy5-python3.14-jupyter-repo2docker-2025.12.0 \
  /nix/store/ifja0qiwgcx74kvmj8qyyqm2wv6wvvcn-rootlesskit-3.1.0 \
  /nix/store/84yqwndz0d6lkrqjy9927905zjb6z84j-clickable-8.10.0 \
  /nix/store/d8ga4lhfbqx6p05r7cfgqhlaqr4va07i-copacetic-0.14.2 \
  /nix/store/gnzys4p2jm9pzgl9cj3sfffqxvvwwggf-devcontainer-0.89.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9rssgb626kzf30zn3lz7ih3dyzm4vb34-clickable-8.10.0-dist \
  /nix/store/5c3x9hzzrll7pan0shab6q4j01nf6d7r-docker-29.9.2 \
  /nix/store/nfiq0flirs1bqnvjvivyds6kqc2n17j7-clickable-8.10.0 \
  /nix/store/ix6s6qf2n0hbdfhmqlj07m0bz23mz4gk-python3.14-jupyter-repo2docker-2025.12.0 \
  /nix/store/qw7c854gyk7n73rvlqw0n29fi82mj04j-devcontainer-0.89.0 \
  /nix/store/gfc0a2cyghvfhx8mm9s85d91i0rw51n7-docker-vackup-0-unstable-2025-12-02 \
  /nix/store/m5cchpmi5qi3dac63syy5wbqvf9kvwax-docker-language-server-0.20.1 \
  /nix/store/l87g061kpg2g99vhvnb6i2jl2qs35mj6-airlift-0.4.0 \
  /nix/store/vzxbq6f9d9vrj2x9wc7z0bp8yir4rvb8-fn-0.6.70 \
  /nix/store/jlaxqvszsymz1sg0isx70gzk3xnc18vi-python3.13-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/xishsp5kdvl74df23zz6a7za5xkr2nl5-charliecloud-0.38 \
  /nix/store/zi993ikm82y5yrkf435j4glfpdspvnvp-docker-25.0.16 \
  /nix/store/zn182cmn4cfm5fk3ps024m1958qak8qh-python3.13-jupyter-repo2docker-2025.12.0 \
  /nix/store/22v2z8zix0kxfl6ls7wsx6gfag990y5h-airlift-0.4.0-dist \
  /nix/store/mvf94rafwdz2myc33c4mn87r7qmdk76m-python3.14-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/7qrc4vlva5r04v7h2rmbx37hcvhcp14q-colima-0.10.3 \
  /nix/store/f7jb0rf9jg4fjzrysfbgf7jiz6zh02in-docker-sbom-0.7.0 \
  /nix/store/6xvv7838s1yajllf4gayqh91b57lzkln-rootlesskit-3.1.0 \
  /nix/store/gi312m4dxd9v9va0nmmkyvd0j3ci9faf-docker-gc-0.1.0-unstable-2015-10-05 \
  /nix/store/9pv64708vz5plals4cd7qj4jlypzx1v7-copacetic-0.14.2 \
  /nix/store/sswwd17438iz2nvkxmrprqixp68apvx8-pipework-2017-08-22 \
  /nix/store/8xya458kb4hxgs313h5b1yfdd7d9xii8-gefyra-2.5.6 \
  /nix/store/wlnkg4z0i5ijzf3n12lx8xs7shl7dbs9-wrkflw-0.8.0
```
---
### `x86_64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- tests.config-nix-unit

  :white_check_mark: 19 packages built:

- charliecloud
- airlift
- copacetic
- clickable
- docker (docker_29)
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- fn-cli
- gefyra
- pipework
- python313Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker
- rootlesskit
- wrkflw
- devcontainer
- colima

---
### `aarch64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- tests.config-nix-unit

  :white_check_mark: 19 packages built:

- airlift
- charliecloud
- copacetic
- clickable
- docker (docker_29)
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
- rootlesskit
- wrkflw
- python313Packages.jupyter-repo2docker
- colima

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- tests.config-nix-unit
