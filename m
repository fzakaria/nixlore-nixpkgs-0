From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-compressor: 4.6 -> 4.7
Date: Tue, 24 Nov 2026 05:33:14 +0000
Message-ID: <592301.c7123055680@nixpkgs.nixlore.dev>
In-Reply-To: <592301@nixpkgs.nixlore.dev>
References: <592301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592301#issuecomment-7123055680
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592301`
Commit: [`899b46fe65bf8a55b5f28f05bad43921bc5d8f14`](https://github.com/NixOS/nixpkgs/commit/899b46fe65bf8a55b5f28f05bad43921bc5d8f14) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/899b46fe65bf8a55b5f28f05bad43921bc5d8f14..pull/592301/head))
Merge: [`4881f88b2826a1d904002388ae88fdf51f9280fe`](https://github.com/NixOS/nixpkgs/commit/4881f88b2826a1d904002388ae88fdf51f9280fe)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45332552552/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dd8maap46z7knnmag84d30nbrsx3mx43-python3.14-django-libsass-0.9 \
  /nix/store/lmmas51519id8g7sn6rr8267g7vpqkyi-python3.14-django-libsass-0.9-dist \
  /nix/store/aqcfx021a1a7fpk7ljdd1h3l61fi0qqz-python3.14-mailman_web-0.0.9-dist \
  /nix/store/fzavbnrmsydq5akmjxfpwk914dz0wif0-python3.14-django-compressor-4.7 \
  /nix/store/0w2cqcrg361ygk0sfnfpmpcwq9h72884-healthchecks-5.0.3 \
  /nix/store/jvdkm9s3r90978xzgyyhirf0ppz45q5j-pretix-2026.9.3 \
  /nix/store/nnc4zrm6yipplrq64f3vw33w2i8r5l2i-python3.14-hyperkitty-1.3.12 \
  /nix/store/9krvww5liqf4s338qwfzga5vh312n34c-python3.13-django-libsass-0.9-dist \
  /nix/store/crjlwlm65w28zk8yyipm5c7v6vn0l4jz-pretix-2026.9.3-dist \
  /nix/store/4bcrq7siwm657aymm43rmsf5v01qa5m8-python3.13-django-compressor-4.7 \
  /nix/store/sjdfdyg06jvyfgl7n615q3y6b0b36gb2-python3.13-django-libsass-0.9 \
  /nix/store/awqsy6l534lxna4581hbqdgb2ymrx3ab-python3.14-django-compressor-4.7-dist \
  /nix/store/lz4rwbjk69br3alfrmv86v0z47c6grhc-python3.14-mailman_web-0.0.9 \
  /nix/store/0asf1ifyqngxgik1g8m7xcgq00z17ggx-python3.13-django-compressor-4.7-dist \
  /nix/store/ig6ddbx15p90zy4c32f9k48775lg11bg-python3.14-hyperkitty-1.3.12-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/91vjgvhah94kxmjcm59981nbhmhib6ws-pretix-2026.9.3 \
  /nix/store/qpknplz5rnx9fkmin45cfzpp6c9mqcf0-python3.14-hyperkitty-1.3.12-dist \
  /nix/store/xx3ff4nv89j1hflj6jn8065qh17cw8m2-python3.13-django-libsass-0.9 \
  /nix/store/safgrq81j5qinpzbf31cfm6xflh9bhw3-python3.13-django-libsass-0.9-dist \
  /nix/store/lwhyzpxj2dv2lf2bbr28rm60wjspy4i3-python3.14-django-libsass-0.9 \
  /nix/store/2n64jjga14qazp5hlqq5b95arijkgc5l-python3.14-mailman_web-0.0.9 \
  /nix/store/g1plj8b7f1dvkrj00a79lwpiqh2z8ws3-python3.14-mailman_web-0.0.9-dist \
  /nix/store/9gnh6n6agmhwklnfwfv8fcc5sm16rn1a-python3.14-django-compressor-4.7-dist \
  /nix/store/zcw1fyax4wam2n1syzfczbds7g240cs1-python3.13-django-compressor-4.7-dist \
  /nix/store/m80gi4jkvj8d92mbq63y7i38w0w2vmp0-python3.14-hyperkitty-1.3.12 \
  /nix/store/j0l30sxmmqhkfnq19awnm13ay93bn9mz-python3.14-django-libsass-0.9-dist \
  /nix/store/pwikj1a3q9801djr0cknxjkn3j7wys42-python3.14-django-compressor-4.7 \
  /nix/store/fc52apn3f0zwkisqid58ilgbmrcvv9qx-healthchecks-5.0.3 \
  /nix/store/jivxrqgb19lc1474prd8dr0s23fa636v-python3.13-django-compressor-4.7 \
  /nix/store/fwi0gji2fxd800mmz4x5zalmni5zkbad-pretix-2026.9.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dw1r2x2naq9jfmqrahr8m6lpnpwbcdkj-python3.14-django-compressor-4.7 \
  /nix/store/ralix0mik49xv9xsz6vq6w6v18lay2cw-python3.13-django-libsass-0.9-dist \
  /nix/store/2pyiw6san3xxw114fbfjm25rp7wslygy-python3.13-django-compressor-4.7-dist \
  /nix/store/8m6xhqd3acwl7fwdinkjbzgy1f7xcq5m-python3.13-django-compressor-4.7 \
  /nix/store/7m9a2rq9g3108vghi51cqpgiqrs0qydd-python3.14-django-libsass-0.9-dist \
  /nix/store/2zl45wjalrrdwjwd5dwzwrnn1v94a1k9-python3.14-django-compressor-4.7-dist \
  /nix/store/gyl543724cc222njfk2gr10qi0rfy6hx-healthchecks-5.0.3 \
  /nix/store/2apa0isx56fna3d7mxgbx45jkw83yz4q-python3.13-django-libsass-0.9 \
  /nix/store/qngnabx2g50nz3lp4vpwkyhq5w6hlqgl-python3.14-django-libsass-0.9
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- healthchecks
- mailmanPackages.hyperkitty
- mailman-web (mailmanPackages.web)
- python313Packages.django-compressor
- python313Packages.django-libsass
- python314Packages.django-compressor
- python314Packages.django-libsass
- pretix

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- healthchecks
- mailmanPackages.hyperkitty
- mailman-web (mailmanPackages.web)
- python313Packages.django-compressor
- python313Packages.django-libsass
- python314Packages.django-libsass
- python314Packages.django-compressor
- pretix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- healthchecks
- python313Packages.django-compressor
- python313Packages.django-libsass
- python314Packages.django-compressor
- python314Packages.django-libsass
