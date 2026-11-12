From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-serializable: 2.1.0 -> 2.2.0
Date: Thu, 12 Nov 2026 19:56:51 +0000
Message-ID: <586676.c6834398350@nixpkgs.nixlore.dev>
In-Reply-To: <586676@nixpkgs.nixlore.dev>
References: <586676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586676#issuecomment-6834398350
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586676`
Commit: [`13dd59f678150d4e3334273ee549e57b13cffbf1`](https://github.com/NixOS/nixpkgs/commit/13dd59f678150d4e3334273ee549e57b13cffbf1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13dd59f678150d4e3334273ee549e57b13cffbf1..pull/586676/head))
Merge: [`a8ad58fe2c8a80d957cb3cf76a717d41899ba719`](https://github.com/NixOS/nixpkgs/commit/a8ad58fe2c8a80d957cb3cf76a717d41899ba719)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43292186159/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g8hyrl42yhb1gxsv5486hqlcwkmq881q-python3.14-py-serializable-2.2.0-dist \
  /nix/store/xwfgsm96p8yi1bbb3fcrcjy7jkxfzx93-python3.13-cyclonedx-python-lib-11.12.0-dist \
  /nix/store/2794dpl5r9kih4smd5z1gl0hbpagw55h-sbom-compliance-tool-0.0.11 \
  /nix/store/k2aakvxca1sd7zbwsmfs5nvxi7v6s901-pip-audit-2.10.1-dist \
  /nix/store/f5wxalm2nz5gv3gf5vm7iaksy5pssl3b-pip-audit-2.10.1 \
  /nix/store/ngw5kphax8xnpxjp12w5dmk71rhxiicv-cyclonedx-python-7.6.0 \
  /nix/store/6ayqshfarswfdif421xs3br1w0pjcywl-python3.14-cyclonedx-python-lib-11.12.0-dist \
  /nix/store/jmnr8yz83vpax1x1gwghsn4g8z7ihg0d-cyclonedx-python-7.6.0-dist \
  /nix/store/cgy0hq638w58rdfhibvdngrzfbncjk3m-sbom-compliance-tool-0.0.11-dist \
  /nix/store/5jq91nxisilxs2dba28by79sv2znvlyg-python3.14-py-serializable-2.2.0 \
  /nix/store/n9b25pi4bnqysysvmifmnwifskfzkqjr-python3.14-cyclonedx-python-lib-11.12.0 \
  /nix/store/jx6avgrxw3flh83jcqd1fsnqd5rgav3y-python3.13-py-serializable-2.2.0 \
  /nix/store/g5fjgzx8d5vvmw117dy134nfi66vjcyg-python3.13-cyclonedx-python-lib-11.12.0 \
  /nix/store/nid4zzngkwg2xqsw3k3v36y1avx5k48q-python3.13-py-serializable-2.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hq8gf8a2lkdmsx5p9j95554mkdlp8m7f-pip-audit-2.10.1 \
  /nix/store/4sxcgzyq9346sszplw03zrqa53s71bkb-pip-audit-2.10.1-dist \
  /nix/store/np020cy3p6gcf3zysvxbgjhh6m3mfx1l-sbom-compliance-tool-0.0.11-dist \
  /nix/store/53fhkxcrhwfa0wng8gillpnfclg995my-sbom-compliance-tool-0.0.11 \
  /nix/store/9cmbry4f0j6bfaf6l6lf8sq37b3lkd9v-cyclonedx-python-7.6.0-dist \
  /nix/store/0l78cp5j5sys1zqdii1bakw42jwjfwkb-python3.13-py-serializable-2.2.0-dist \
  /nix/store/vmphy36fpdxzlsn4nap7h6svcmsfpkp7-python3.14-cyclonedx-python-lib-11.12.0 \
  /nix/store/w2id479ic88jdymz2pgb81kal4ckcx2a-python3.13-py-serializable-2.2.0 \
  /nix/store/fmh1awq8c2paln87j4hdmgbr7c2y8zb6-cyclonedx-python-7.6.0 \
  /nix/store/r9pvhryl69g2rd41wklag9qwn4qjbrly-python3.13-cyclonedx-python-lib-11.12.0-dist \
  /nix/store/65fwa33jnsydnww9b6mn8yph0d4xl6qb-python3.13-cyclonedx-python-lib-11.12.0 \
  /nix/store/549n6rc7wi84mhj44i1d0mf9fqbz4phb-python3.14-py-serializable-2.2.0 \
  /nix/store/68nwv1rl0nzh7b3hcwf5a0imrvz35kci-python3.14-py-serializable-2.2.0-dist \
  /nix/store/a9m40xjwnd2f4a138288nydl9h1648m1-python3.14-cyclonedx-python-lib-11.12.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n36g3mlbrdn1ds8zsdlak8wr35wb14mb-pip-audit-2.10.1 \
  /nix/store/jf2plkg46yd3xnl311qrif8cgkj02nra-cyclonedx-python-7.6.0 \
  /nix/store/krk543mx3s29cqfziwmh4ypnhrdl2zv2-checkov-3.3.26-dist \
  /nix/store/dh4izjw8wcarx7617piihfxnzzslx686-python3.14-cyclonedx-python-lib-11.12.0 \
  /nix/store/bhpi2rdkaxcypcf2vmbhk26gwadf7r7l-python3.13-cyclonedx-python-lib-11.12.0-dist \
  /nix/store/kz2k4d6hwqrayyfr03wn3g1gbad6jjbd-python3.13-py-serializable-2.2.0 \
  /nix/store/1h8bvw9ngcv0ng67ich7jdnhfdgpg4pd-cyclonedx-python-7.6.0-dist \
  /nix/store/hnmp2ydpvaxgikjg4rpdlzxxabsklrsz-python3.14-py-serializable-2.2.0-dist \
  /nix/store/n7zbznha3cgi0k41w6c8s2kblm81lx2d-python3.13-cyclonedx-python-lib-11.12.0 \
  /nix/store/5zf6ynzvwlcgfdwhzi9m8dk6q5mimiw6-python3.13-py-serializable-2.2.0-dist \
  /nix/store/f4xfprfxkh9npm2f38b87h15xvrdjskz-python3.14-py-serializable-2.2.0 \
  /nix/store/irdi7c2fxrpskj2ykdfvw01mrgdgca8j-checkov-3.3.26 \
  /nix/store/n159g527zz5wp5q75cjv6l01przfk33r-pip-audit-2.10.1-dist \
  /nix/store/s7sddszgvfz9psr2smjqngsvm6nwsprx-python3.14-cyclonedx-python-lib-11.12.0-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- checkov

  :white_check_mark: 7 packages built:

- cyclonedx-python
- python313Packages.cyclonedx-python-lib
- python313Packages.py-serializable
- python314Packages.cyclonedx-python-lib
- python314Packages.py-serializable
- pip-audit
- sbom-compliance-tool

---
### `aarch64-linux`

  :x: 1 package failed to build:

- checkov

  :white_check_mark: 7 packages built:

- cyclonedx-python
- python313Packages.cyclonedx-python-lib
- python313Packages.py-serializable
- python314Packages.cyclonedx-python-lib
- python314Packages.py-serializable
- pip-audit
- sbom-compliance-tool

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- checkov
- cyclonedx-python
- pip-audit
- python313Packages.cyclonedx-python-lib
- python313Packages.py-serializable
- python314Packages.cyclonedx-python-lib
- python314Packages.py-serializable
