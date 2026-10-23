From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.strawberry-graphql-django: 0.86.5 -> 0.88.0
Date: Fri, 23 Oct 2026 12:57:23 +0000
Message-ID: <550462.c6365405229@nixpkgs.nixlore.dev>
In-Reply-To: <550462@nixpkgs.nixlore.dev>
References: <550462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550462#issuecomment-6365405229
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 550462`
Commit: [`8293b40a8b83a4ec33e09866c4a3f38523671f52`](https://github.com/NixOS/nixpkgs/commit/8293b40a8b83a4ec33e09866c4a3f38523671f52) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8293b40a8b83a4ec33e09866c4a3f38523671f52..pull/550462/head))
Merge: [`56e59a7bff7706ec1932692a0cb93f203277fda5`](https://github.com/NixOS/nixpkgs/commit/56e59a7bff7706ec1932692a0cb93f203277fda5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39955848443/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1ypviki7h1n325m8cbjpmkz7ymx7w82z-python3.14-netbox-inventory-2.7.1 \
  /nix/store/9kanwz7mxfv19spw0v0mkgqfmkpm51np-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/dsrdfypxz3qdhhqsm2g9cm5ch4c1n8vn-python3.14-netbox-bgp-0.20.2 \
  /nix/store/hc8nvim6acs2cc9vr2ml9jsgcgy6g0s7-python3.14-netbox-routing-0.5.0 \
  /nix/store/3wnm07kx0xf7a1383d8zg3dgmz0h1gg8-python3.14-netbox-documents-0.8.5 \
  /nix/store/4akxzdqr4gnlhh6vr6r70n9fmdwp8jsg-python3.14-netbox-floorplan-plugin-0.9.2 \
  /nix/store/7aanf9ffq3j8h98y6dk552ilgh21nn7b-python3.14-netbox-qrcode-1.0.0-dist \
  /nix/store/9x3i7wmkwkdxph216bfkwyqbbz7vs4k3-python3.14-netbox-data-flows-1.5.4 \
  /nix/store/4czyr6p30d0n12yj6scpq4y1jf5xlnc9-python3.14-netbox-plugin-prometheus-sd-2.2.0-dist \
  /nix/store/r2j25y58v056b4ip2scm44xl530qb2yk-python3.14-netbox-attachments-12.0.0-dist \
  /nix/store/a7cfkrc0pb9f6xxvnjrzfq54wbb3fj5d-python3.14-netbox-custom-objects-0.7.0 \
  /nix/store/lcwk3xz35p7a9afvz7kcv1ncrq09grfm-python3.14-netbox-lists-4.0.4-dist \
  /nix/store/rx86dx7mij55m5qv0bvzx6d9798lhw4x-python3.14-netbox-security-1.6.8-dist \
  /nix/store/il9h7gs16pppab77cap9bknx9bv3nlmf-python3.14-netbox-secrets-3.1.1-dist \
  /nix/store/yjdwm0dik5k1s34ic5y2n22fscdpgpz7-python3.14-netbox-topology-views-4.7.0 \
  /nix/store/n6yjz76ss49qpdr2cfjn6n3x60kqsf8q-python3.14-netbox-reorder-rack-1.1.5-dist \
  /nix/store/zyvprg9gg7vmpvnq7p48bp3hyia9ws9z-python3.13-strawberry-graphql-django-0.88.0-dist \
  /nix/store/z6gwj3cai5pq872y319jglq7fc4fjri7-python3.14-netbox-qrcode-1.0.0 \
  /nix/store/4yahg61sl8iib6w7pn6ws2rqjvnk5yy7-python3.14-netbox-lifecycle-1.1.10-dist \
  /nix/store/mx9clca2q1fpphzxgfqnlzhlzz9qi5lh-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/ax0lynr80zmbfmmvkam6crkbvr2iw6r1-python3.14-netbox-contract-2.5.0 \
  /nix/store/7l08r2n5gffqm2is78g99mis4ipih9k6-python3.14-netbox-reorder-rack-1.1.5 \
  /nix/store/51qx7pcz3wdmhcr1xy8yp1dfgwa453nx-python3.14-strawberry-graphql-django-0.88.0 \
  /nix/store/j7585qm25hpfi5axfar8bxqmpx36ia3h-python3.14-strawberry-graphql-django-0.88.0-dist \
  /nix/store/q22qawk8kpl674jr341mywm2zfmcq9dy-python3.14-netbox-interface-synchronization-4.5.8-dist \
  /nix/store/bcdnvy85z2bng86kr0n0jbl75vpcfllc-python3.14-netbox-config-backup-2.2.2 \
  /nix/store/w0kq44f8s6dsm6adsr4hchsfnm654wpi-netbox-4.7.3 \
  /nix/store/92div7mh5hdfkvwyqmw5rl0yr17x6kyl-python3.13-strawberry-graphql-django-0.88.0 \
  /nix/store/qfgg7qn6pyjymvhxpp4m8rclz3369l9n-python3.14-netbox-contract-2.5.0-dist \
  /nix/store/naha2nibm2l0q6s2y04wfcfp7ip9l6z9-python3.14-netbox-documents-0.8.5-dist \
  /nix/store/zgj43f7pvdpp2bdv8mj412vjzmd1rklv-python3.14-netbox-data-flows-1.5.4-dist \
  /nix/store/2p0f9qwiss1kmbdgzkxiii94g4ip067s-python3.14-netbox-inventory-2.7.1-dist \
  /nix/store/6rb4p111mjx9gxn7ahwv5gqwqck1cnn6-python3.14-netbox-lists-4.0.4 \
  /nix/store/iqcipsx9kpp1zs8i398vs0mnl94xj37f-python3.14-netbox-config-backup-2.2.2-dist \
  /nix/store/kdnkr7spa9dip96xqly9p53hay7h43nb-python3.14-netbox-lifecycle-1.1.10 \
  /nix/store/j6y2ry6awrjrqvl1953zdlgn8dx81pj1-python3.14-netbox-plugin-prometheus-sd-2.2.0 \
  /nix/store/r3zfa5mr1h5gdpikci03mg30z1mzyal7-python3.14-netbox-routing-0.5.0-dist \
  /nix/store/rvhwz38q4s8j74vsbfp5yqjmamfmkyqx-python3.14-netbox-topology-views-4.7.0-dist \
  /nix/store/k9y74dz5nhivbdxfc0bwmlgrx0jf60xw-python3.14-netbox-attachments-12.0.0 \
  /nix/store/bs42pl55a925x94bv4vpkp9j2ighh67f-python3.14-netbox-secrets-3.1.1 \
  /nix/store/f9wciwgk374nls3hk7c81i1cxyj7c30q-python3.14-netbox-floorplan-plugin-0.9.2-dist \
  /nix/store/1y5dq8y5nhcnf70v6g4m8si7p4pz91vb-python3.14-netbox-security-1.6.8 \
  /nix/store/ja4p6vigvigp11invc55r3m3s761iml4-python3.14-netbox-custom-objects-0.7.0-dist \
  /nix/store/6fmcy3biz6sa6qy12gmb831znbjgm1bm-python3.14-netbox-interface-synchronization-4.5.8 \
  /nix/store/qiba1m1n37x6n2422s3bh3jdzmglh0wj-python3.14-netbox-bgp-0.20.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h06xwwm7vlzi2hz0klc4z9vfjliq5hsg-python3.13-strawberry-graphql-django-0.88.0-dist \
  /nix/store/8grqk62a733aa0djjjv0fp6vsb21lhhf-python3.13-strawberry-graphql-django-0.88.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lii3iqckj5s3198w7wk7144dspjrbgkh-python3.13-strawberry-graphql-django-0.88.0 \
  /nix/store/zqv835hnx6nhnbpr279g09rkz0ghbb1h-python3.14-strawberry-graphql-django-0.88.0-dist \
  /nix/store/mq4ccb67v56qqmk3nnkfr01z2j8j04l5-python3.14-strawberry-graphql-django-0.88.0 \
  /nix/store/spfds68sps1rk1qrszbgfp1w6akp1cx1-python3.13-strawberry-graphql-django-0.88.0-dist
```
---
### `x86_64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- netbox_4_6

  :white_check_mark: 23 packages built:

- netbox
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-config-backup
- python314Packages.strawberry-graphql-django
- python313Packages.strawberry-graphql-django

---
### `aarch64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- netbox_4_6

  :x: 22 packages failed to build:

- netbox
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-documents
- python314Packages.strawberry-graphql-django

  :white_check_mark: 1 package built:

- python313Packages.strawberry-graphql-django

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 14 packages marked as broken and skipped:

- netbox
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- netbox_4_6

  :white_check_mark: 2 packages built:

- python313Packages.strawberry-graphql-django
- python314Packages.strawberry-graphql-django
