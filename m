From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarn-berry: 4.14.1 -> 4.18.0
Date: Thu, 27 Aug 2026 19:53:08 +0000
Message-ID: <555729.c5444467868@nixpkgs.nixlore.dev>
In-Reply-To: <555729@nixpkgs.nixlore.dev>
References: <555729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5444467868
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#555729](https://github.com/NixOS/nixpkgs/pull/555729)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 555729 -p yarn-berry_4 -p yarn-berry_4.tests -p aws-cdk-cli -p cockpit-zfs -p corepack -p dokieli -p eas-cli -p grafana -p hedgedoc -p home-assistant-custom-lovelace-modules.advanced-camera-card -p home-assistant-custom-lovelace-modules.horizon-card -p insulator2 -p joplin-cli -p koito.client -p learn6502 -p linkwarden -p mastodon -p napi-rs-cli_3 -p outline -p peacock -p pgadmin4 -p prettier -p proton-authenticator -p python3Packages.locust.webui -p synapse-admin -p tilt -p uppy-companion -p vultisig-cli`
Commit: [`d6b70ff65c3f2f51606bec61e0e6cbd62562ba49`](https://github.com/NixOS/nixpkgs/commit/d6b70ff65c3f2f51606bec61e0e6cbd62562ba49) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d6b70ff65c3f2f51606bec61e0e6cbd62562ba49..pull/555729/head))
Merge: [`ccdeb8e28589c77862e6cfd0b0be6de8032766e1`](https://github.com/NixOS/nixpkgs/commit/ccdeb8e28589c77862e6cfd0b0be6de8032766e1)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33144531569/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/ax424ci39xad5mmj9wv3nr3l40jcxg3d-joplin-cli-3.6.2 \
  /nix/store/5iiyjq7qjfbmcczy2hs94l2p2qj5qj1a-pgadmin-9.14 \
  /nix/store/8lfwv99wwk69761b0s4zm6mw168pn91p-hedgedoc-1.12.0 \
  /nix/store/finb58k9px5gb057kmr6vi32v42ga2f8-learn6502-0.7.0 \
  /nix/store/2gd9g2sqrgi57gnsxma9v7a58r85cfsg-yarn-berry-4.18.0-test-version \
  /nix/store/n67qjnjh0cxkgn7f96ckrhf37x2m12ki-uppy-companion-6.2.0 \
  /nix/store/cymi275wb0pr690sdri7yjrzs86gylls-grafana-13.1.4 \
  /nix/store/fdhqnhc1gjdqs7ngrzsmpj69vjb2pd7j-locust-ui-2.46.3 \
  /nix/store/y0wnf55ywnfndl9j77zza1850nv3ms5j-dokieli-0-unstable-2026-08-10 \
  /nix/store/mgkpjypjrxdxz1y3lnyhana58vaaaqv4-synapse-admin-0.11.1 \
  /nix/store/7y3xigcg9n6ljihvgpfcjzwkz6dqq3kf-corepack-0.35.0 \
  /nix/store/ys6dvbkl8lc62nxqczwyab10akwb1nhz-tilt-0.37.6 \
  /nix/store/xsq7ydrc7xyf6amj4axcknpall0nd3zc-yarn-berry-4.18.0 \
  /nix/store/fxww5ljpc3ninh5dqjw80kyhcw4y1vnz-napi-rs-cli-3.7.4 \
  /nix/store/d8j7zqinz64i7a2wsj5wpd1xhs3h47pg-advanced-camera-card-7.27.4 \
  /nix/store/c61gqmqrf2p56bzqg1w3v8hflcn52khf-aws-cdk-cli-2.1138.0 \
  /nix/store/a4knmzblpy20q8747h5lp5wa1rnizpfx-vultisig-cli-0.12.0 \
  /nix/store/79y36ksqnxpnd703n7pgipxfbj7hzg72-proton-authenticator-1.1.6 \
  /nix/store/avqjvqs3c0f2lvqmz4ndiij1cznmcgwb-horizon-card-1.5.3 \
  /nix/store/3w25zg4hwbqmcj9pwpc0wxw1rp98j30w-eas-cli-20.4.0 \
  /nix/store/db0kddpnsn28h51w6bhk7bs11x2fwrar-pgadmin-9.14-dist \
  /nix/store/dz51n1qnssl72m2pbsl4iv5mbasvjyna-mastodon-4.6.6 \
  /nix/store/5h9ip7ivmlsj5mj4619r39490vs3pss7-cockpit-zfs-1.3.0 \
  /nix/store/2796qil2cqmf887sq2g5dfsmhjigyf40-koito-frontend-0.3.2 \
  /nix/store/bszhw9ag4w68q0snwraryhwcywyw74g2-peacock-8.8.1 \
  /nix/store/b69yy6ji055jscak7pci7699aqmfdb55-prettier-3.9.6 \
  /nix/store/1jgxcpgm2323pxysz0sxvv4pssymvjw2-outline-1.9.2 \
  /nix/store/mjv63mwghd3hv6xk7xcv2bzvv5l6h6fb-linkwarden-2.14.0 \
  /nix/store/imka61zxzjr419dp8w7rmaqhy956adyy-insulator2-2.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/6pnz431p7qwaray6q8ian93gpazj6j4r-peacock-8.8.1 \
  /nix/store/ryafalc6zdd029svd84ixhl8yh5qlp1n-vultisig-cli-0.12.0 \
  /nix/store/4m7zv9zb8vq4bjsfzd79rdfpr6wbp41a-grafana-13.1.4 \
  /nix/store/9km81xkn5z18nqdcbkakcx6s7blysg77-corepack-0.35.0 \
  /nix/store/rrlb2qkwc9z91wyg5zagz53lkf3hrnkg-eas-cli-20.4.0 \
  /nix/store/b17xnb72hjksidxp012dv6qngfsh3y8k-advanced-camera-card-7.27.4 \
  /nix/store/2p6qgb0v1gljg77hcnj86dml5j7h9ljl-learn6502-0.7.0 \
  /nix/store/pz71gk0alr5hlj9mz3rj3rjiv4v65par-pgadmin-9.14-dist \
  /nix/store/0gs4czfbm72dqi5bygxx45rjk6nc3lpp-cockpit-zfs-1.3.0 \
  /nix/store/2kkznnjsdq5iszc2yr4il8rj89k9ghp8-uppy-companion-6.2.0 \
  /nix/store/qxfagqw1b71113zc9chl2cpcr97izp9a-synapse-admin-0.11.1 \
  /nix/store/c89qp9x83113v6sqib0aj4l9z7sac25g-dokieli-0-unstable-2026-08-10 \
  /nix/store/0wqi7q84s6whw36gfmpgmka0ly4bzf44-yarn-berry-4.18.0 \
  /nix/store/sawqw6izhm72hmps8yg5pim6417cs8gs-yarn-berry-4.18.0-test-version \
  /nix/store/5g3xw7aqwpd9anaj0x3v8qjfm7akfax8-outline-1.9.2 \
  /nix/store/84pxmgb00l13k3dp40c10cnq86nbwhrd-locust-ui-2.46.3 \
  /nix/store/p1glby4yqb0r43lnvkhy8vi92a437dj4-hedgedoc-1.12.0 \
  /nix/store/s6za40bii73dsxhgk8fcdv534lm3yxdj-aws-cdk-cli-2.1138.0 \
  /nix/store/jrrbdw6xsq7xs2brba31nrh64pspnb7n-pgadmin-9.14 \
  /nix/store/jasa0fs6fk7xr5mpw24jfv5yxblgdl92-napi-rs-cli-3.7.4 \
  /nix/store/8wjgja6h0nxjf2wy1bliqv5g2imds9as-proton-authenticator-1.1.6 \
  /nix/store/vcfn47cbs68202sr7c5k5772lf8dvg3v-prettier-3.9.6 \
  /nix/store/9dn0y7xp4572lcygrjd7q1fzikpqgck6-insulator2-2.14.0 \
  /nix/store/7460mvww01v4psp6q1hvp5qnmqg7j6ss-horizon-card-1.5.3 \
  /nix/store/lnsvw7c98ih50c26cykh9awica0fmms2-joplin-cli-3.6.2 \
  /nix/store/1h32mdq1ahmf9w6n1fc30hdydcv77fvz-tilt-0.37.6 \
  /nix/store/v1fj1lm8h1y2rrvv583al0chpl45rw8z-mastodon-4.6.6 \
  /nix/store/fsnasbmqsjhrg0w4854s9297r3azisb1-koito-frontend-0.3.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/fjpfjgz6yav27bxgpvr7asg3cd4hz8pq-locust-ui-2.46.3 \
  /nix/store/aqwvcgj3b4bd8zjp2nmmd1b7v6jl0zzk-vultisig-cli-0.12.0 \
  /nix/store/2f709ydcada1nax3pazw6jrnwichvdgv-pgadmin-9.14-dist \
  /nix/store/lvg1ba7rv9mlj8dzcmjwj7aa2c4ida9r-corepack-0.35.0 \
  /nix/store/mh6z4n6sa0fhwkmry59sykhhxnqp7ixv-dokieli-0-unstable-2026-08-10 \
  /nix/store/cy5cjaxg3anxfld8kyalkb1dfzmwp2r3-eas-cli-20.4.0 \
  /nix/store/scrzrvik04ldbsi3afzymzm2b4z68hdi-tilt-0.37.6 \
  /nix/store/iws566bqycbpzpnb40wkijbajxlw2dkw-koito-frontend-0.3.2 \
  /nix/store/2d1c48i2qx48nm1n1vfifj1vaarncmxd-horizon-card-1.5.3 \
  /nix/store/7hv59ca9iqkyxm4wfw9s0za4qjn5mhw2-napi-rs-cli-3.7.4 \
  /nix/store/d24jhpfzzzy67sx91s1qxbas7why0gzk-synapse-admin-0.11.1 \
  /nix/store/4118xb1lgnzbc4jnzr96ck22isl0rbqc-advanced-camera-card-7.27.4 \
  /nix/store/0p0ahn39p4hrgwidj0s069xi5fxxc8v8-pgadmin-9.14 \
  /nix/store/h03n8b6acj6nkv3va8yjxmfslghmf94x-grafana-13.1.4 \
  /nix/store/43q0qy8qib3zag695fgi03zkbfxk81h2-yarn-berry-4.18.0-test-version \
  /nix/store/hlidjxcx6bdb1zjp1y0xsm8ish5wpjz3-proton-authenticator-1.1.6 \
  /nix/store/rdwsm85i48i9s5hl2b91d0jsxz150nry-joplin-cli-3.6.2 \
  /nix/store/rym9zy1niw7aa47xp85s9asg8rhs7paq-yarn-berry-4.18.0 \
  /nix/store/z7lpq522sh5k4lx58s2dgwd8rxn774km-prettier-3.9.6 \
  /nix/store/9s4inwvvswjb65qqadn75b0146vlcgh1-aws-cdk-cli-2.1138.0
```
---
### `x86_64-linux`

  :white_check_mark: 28 packages built:

- aws-cdk-cli
- cockpit-zfs
- corepack
- dokieli
- eas-cli
- grafana
- hedgedoc
- home-assistant-custom-lovelace-modules.advanced-camera-card
- home-assistant-custom-lovelace-modules.horizon-card
- insulator2
- joplin-cli
- koito.client
- learn6502
- linkwarden
- mastodon
- napi-rs-cli_3
- outline
- peacock
- pgadmin4
- prettier
- proton-authenticator
- python3Packages.locust.webui
- synapse-admin
- tilt
- uppy-companion
- vultisig-cli
- yarn-berry_4
- yarn-berry_4.tests.version

---
### `aarch64-linux`

  :white_check_mark: 27 packages built:

- aws-cdk-cli
- cockpit-zfs
- corepack
- dokieli
- eas-cli
- grafana
- hedgedoc
- home-assistant-custom-lovelace-modules.advanced-camera-card
- home-assistant-custom-lovelace-modules.horizon-card
- insulator2
- joplin-cli
- koito.client
- learn6502
- mastodon
- napi-rs-cli_3
- outline
- peacock
- pgadmin4
- prettier
- proton-authenticator
- python3Packages.locust.webui
- synapse-admin
- tilt
- uppy-companion
- vultisig-cli
- yarn-berry_4
- yarn-berry_4.tests.version

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 19 packages built:

- aws-cdk-cli
- corepack
- dokieli
- eas-cli
- grafana
- home-assistant-custom-lovelace-modules.advanced-camera-card
- home-assistant-custom-lovelace-modules.horizon-card
- joplin-cli
- koito.client
- napi-rs-cli_3
- pgadmin4
- prettier
- proton-authenticator
- python3Packages.locust.webui
- synapse-admin
- tilt
- vultisig-cli
- yarn-berry_4
- yarn-berry_4.tests.version
