From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nocasedict: 2.2.0 -> 2.3.0a0
Date: Sat, 24 Oct 2026 22:03:28 +0000
Message-ID: <539344.c6390092042@nixpkgs.nixlore.dev>
In-Reply-To: <539344@nixpkgs.nixlore.dev>
References: <539344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539344#issuecomment-6390092042
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 539344 --eval local`
Commit: [`e98980a2e28ae0353fff04ad822a7df1cab9582f`](https://github.com/NixOS/nixpkgs/commit/e98980a2e28ae0353fff04ad822a7df1cab9582f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e98980a2e28ae0353fff04ad822a7df1cab9582f..pull/539344/head))
Merge: [`f321775d04a7635ea40fd59eab2696a0ea73e19c`](https://github.com/NixOS/nixpkgs/commit/f321775d04a7635ea40fd59eab2696a0ea73e19c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40134971361/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zhma13y8rhwn3jdxhvydjinx1v1wb8yl-python3.13-nocasedict-2.3.0a0 \
  /nix/store/c7i8k6xdzydkbbm2kghay1hlw1vwrm4m-python3.14-pywbem-1.9.1-dist \
  /nix/store/i9m4n24vha5pzcqhn2551wkry3ark8m8-python3.14-nocasedict-2.3.0a0 \
  /nix/store/2ijg807qpzdli33asp5ssgbqvsp96072-check-esxi-hardware-20250716 \
  /nix/store/kzwvvy3rdfq1k0igf9jy0r6j7k7rqipd-python3.13-pywbem-1.9.1-dist \
  /nix/store/6yjxmjagxxcap3h06ir7jc6slacfnqza-python3.13-nocasedict-2.3.0a0-dist \
  /nix/store/fr0aq8lvfq9mcmhwx7xqcwmbbcwxn1i7-python3.14-pywbem-1.9.1 \
  /nix/store/8jr5dz4fcqm258zvj5hxhdvkmijmdy9c-python3.14-nocasedict-2.3.0a0-dist \
  /nix/store/85nkbbq4kj0gc8pig0sqdqddpqrkhzrs-python3.13-pywbem-1.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p4xv5nhnbjhbirwp16rm6v5niv4mxy67-python3.13-nocasedict-2.3.0a0 \
  /nix/store/z2pansrmv8qchwhhk5jiaml9xnvxxf16-python3.13-pywbem-1.9.1-dist \
  /nix/store/p3ccriahdwxwh36w7bx6qdkmiis4w63y-check-esxi-hardware-20250716 \
  /nix/store/1vxjmwin2cgh3541jwri7rncmdvbfmsm-python3.14-nocasedict-2.3.0a0 \
  /nix/store/d60accidwm18ba88b69avfxfjsf7fzra-python3.13-nocasedict-2.3.0a0-dist \
  /nix/store/9na3rayr49fqig4vykhly3lcg13gjaw8-python3.13-pywbem-1.9.1 \
  /nix/store/4v3m74r0v5i8rai4mkg9nwlgc61gn186-python3.14-pywbem-1.9.1-dist \
  /nix/store/h1lh0m331qbh5y1im46wiizwd0a7amcc-python3.14-nocasedict-2.3.0a0-dist \
  /nix/store/k14hn023bg8ff3bg6igbzac43zqf183h-python3.14-pywbem-1.9.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/di14l96iiarcag7vkcnd5lmxarw2n6w6-python3.13-nocasedict-2.3.0a0-dist \
  /nix/store/ia4b58jkdidab2pcx81fch5945pmakq5-python3.14-nocasedict-2.3.0a0 \
  /nix/store/r6pgq7a9xv1z9p3ppmldzc76hgwya612-python3.13-nocasedict-2.3.0a0 \
  /nix/store/ali8ddvh0nf6fyig8v6s3di2jms2myr7-python3.14-nocasedict-2.3.0a0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.nocasedict
- python314Packages.nocasedict
- python313Packages.pywbem
- python314Packages.pywbem
- nagiosPlugins.check_esxi_hardware

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.nocasedict
- python314Packages.nocasedict
- python314Packages.pywbem
- nagiosPlugins.check_esxi_hardware
- python313Packages.pywbem

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- nagiosPlugins.check_esxi_hardware
- python313Packages.pywbem
- python314Packages.pywbem

  :white_check_mark: 2 packages built:

- python313Packages.nocasedict
- python314Packages.nocasedict
