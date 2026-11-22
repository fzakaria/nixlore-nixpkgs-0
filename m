From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysilero-vad: 3.4.0 -> 3.4.1
Date: Sun, 22 Nov 2026 20:14:27 +0000
Message-ID: <591766.c7085069046@nixpkgs.nixlore.dev>
In-Reply-To: <591766@nixpkgs.nixlore.dev>
References: <591766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591766#issuecomment-7085069046
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591766`
Commit: [`066220b682108f6009ee8844066aad3de688ea0d`](https://github.com/NixOS/nixpkgs/commit/066220b682108f6009ee8844066aad3de688ea0d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/066220b682108f6009ee8844066aad3de688ea0d..pull/591766/head))
Merge: [`782ff6a72b1a990b0b5627d329279cca7df82696`](https://github.com/NixOS/nixpkgs/commit/782ff6a72b1a990b0b5627d329279cca7df82696)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45063752545/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/000kb6pdydgalsd6axbpa2nfyhm00iki-piper-tts-1.8.0-dist \
  /nix/store/1brc9wqhsnlxnmspyc2mcicgkr4f2gvk-wyoming-piper-2.5.4 \
  /nix/store/cxfak29zs0ycf4l33ncxa1s1kn6ypx7v-speech-to-phrase-1.4.3 \
  /nix/store/laabnvnbpsmdbb17ljh6mrvic728ly8s-calibre-9.17.0 \
  /nix/store/6y8psn1gg873b7br4mb0y45jf4ay2gk6-speech-to-phrase-1.4.3-dist \
  /nix/store/51diyn9bn7pc8fwf3iyg4cirhkr4fjf8-wyoming-piper-2.5.4-dist \
  /nix/store/zh99x4q0ax5qz06mmrhkf062w32q7jvp-unbook-0.9.1 \
  /nix/store/zy2hpvw4yfd8azxrr9nsx6p8qzj5w8nw-python3.14-pysilero-vad-3.4.1-dist \
  /nix/store/95a4gmvzzmkdrhdfg285a93yll7h3zhk-python3.13-pysilero-vad-3.4.1 \
  /nix/store/ida71w8g40pfcclqzbgr8nz66mwqrllb-python3.14-pysilero-vad-3.4.1 \
  /nix/store/25bgjrh2qp7d37n1sg0qnzyv8mfvxwd4-python3.13-pysilero-vad-3.4.1-dist \
  /nix/store/skg880rld1gwmq8v5gkfail1cxrr7qxs-wyoming-faster-whisper-3.9.1 \
  /nix/store/95vcj9q9byjyk1ihx7dgnyrmkh5b7a9v-piper-tts-1.8.0 \
  /nix/store/167r4nw0c1987iv3sf62wn0g9l5bhr30-wyoming-faster-whisper-3.9.1-dist \
  /nix/store/h02vi8aglvv326nggmg9cwww9xr8lwd0-convertx-0.20.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hajck47jx2a50j5d65r2jivbw74ayx6a-convertx-0.20.0 \
  /nix/store/mhm7bfvfq3ciy2px8aaak148h739738d-python3.14-pysilero-vad-3.4.1-dist \
  /nix/store/76hwzqi57i41b2y97a0q1ky6cmqg4z30-wyoming-piper-2.5.4 \
  /nix/store/1cx7kzszfhhnym7d7fgvcx83srp03j1j-piper-tts-1.8.0 \
  /nix/store/33502z20fh8gcqrcrbiinsfw63aikpa3-python3.13-pysilero-vad-3.4.1-dist \
  /nix/store/70pn4xcxb5a2lx4baamx8gikkbiqqcib-piper-tts-1.8.0-dist \
  /nix/store/c7gmhk72p1329kaw5ycxabpan8dhci0x-calibre-9.17.0 \
  /nix/store/fmxyv2nyzwxnqp16x0kpl2kibmfkxsjl-python3.14-pysilero-vad-3.4.1 \
  /nix/store/n7akvrh05w9pr5ixqf3ig7rxwzxa3853-wyoming-piper-2.5.4-dist \
  /nix/store/nkly4l8n5jp3fppq5di8m15q8b3xd4bp-wyoming-faster-whisper-3.9.1 \
  /nix/store/ybfg90sdsbq5dhls6m88h3rrlhnccxp8-python3.13-pysilero-vad-3.4.1 \
  /nix/store/ylzs9g3ygc6ka5vxbsbasfd519wzmd4r-wyoming-faster-whisper-3.9.1-dist \
  /nix/store/0wp152y3n2dmv9kjp29myv4q4yrmvib0-unbook-0.9.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mvw23aclq9g44mzp34sh386p36s5xnlv-wyoming-piper-2.5.4 \
  /nix/store/1lgf295i0xjdsfkyl1lkspnif7gng1cg-wyoming-piper-2.5.4-dist \
  /nix/store/dsc2w4rvfl7qy8yj5la9yijw6ircyvc5-piper-tts-1.8.0 \
  /nix/store/lx5y9q0jxmqwf1r471fyp3lvbnvr0l9r-wyoming-faster-whisper-3.9.1 \
  /nix/store/mm2ndxb72za8pafyralwpy4f53acppmc-python3.13-pysilero-vad-3.4.1 \
  /nix/store/k5hyq8pg81x24cwnwf7mgs9mj3mcw7fi-piper-tts-1.8.0-dist \
  /nix/store/ziqqw4vm9nbyw9g2yfdpjvsyizia0v8f-wyoming-faster-whisper-3.9.1-dist \
  /nix/store/cy7l0383gjpq35z4lpisfv6r0bqkp483-python3.14-pysilero-vad-3.4.1-dist \
  /nix/store/sal4vbrsh69hbm6yi78p51q0flxp3h23-python3.14-pysilero-vad-3.4.1 \
  /nix/store/nqyz9j6iv64mnrqdlh3ldsv27rsgsmh3-python3.13-pysilero-vad-3.4.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- piper-tts
- calibre
- python314Packages.pysilero-vad
- python313Packages.pysilero-vad
- unbook
- speech-to-phrase
- wyoming-piper
- wyoming-faster-whisper
- convertx

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- piper-tts
- python313Packages.pysilero-vad
- python314Packages.pysilero-vad
- calibre
- unbook
- wyoming-piper
- wyoming-faster-whisper
- convertx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- piper-tts
- python313Packages.pysilero-vad
- python314Packages.pysilero-vad
- wyoming-faster-whisper
- wyoming-piper
