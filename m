From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.striprtf: 0.0.32 -> 0.0.33
Date: Fri, 23 Oct 2026 09:57:55 +0000
Message-ID: <554746.c6362316254@nixpkgs.nixlore.dev>
In-Reply-To: <554746@nixpkgs.nixlore.dev>
References: <554746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554746#issuecomment-6362316254
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554746`
Commit: [`f973a8bcb38d6096905e67cf2d976c79d71d249e`](https://github.com/NixOS/nixpkgs/commit/f973a8bcb38d6096905e67cf2d976c79d71d249e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f973a8bcb38d6096905e67cf2d976c79d71d249e..pull/554746/head))
Merge: [`6ac77efe5c616011810f17f92e6ef7583e96dca6`](https://github.com/NixOS/nixpkgs/commit/6ac77efe5c616011810f17f92e6ef7583e96dca6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39922367397/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0h5af80k1pj3qsbx4qgkssa4b68g0zay-python3.14-llama-index-readers-file-0.7.0-dist \
  /nix/store/4bsc6667jankhswjk6arnlnh9asjv5n6-python3.13-credsweeper-1.19.3-dist \
  /nix/store/gk2ki3dk7s8c72cbscc3pwp767g1p517-homeassistant-test-knx-2026.10.2 \
  /nix/store/nf4fplkl9g1j7fwkpfkgx2l8ws9jhdd6-python3.14-credsweeper-1.19.3-dist \
  /nix/store/0kcsyw78rm3054jkzichcbcky9943qq8-lue-0.5.0-dist \
  /nix/store/zlq87ssx0169ngv2cimgh6lmlxprdvjh-python3.13-credsweeper-1.19.3 \
  /nix/store/3wpj9mq2alpmzrg5z9x6h2d2pwhwqmcf-python3.14-credsweeper-1.19.3 \
  /nix/store/kklll71swdwdi1s5cnxqbm863476mnsc-python3.14-llama-index-readers-s3-0.7.0-dist \
  /nix/store/k51a69mn0pv9w2p9vznif41i54alcsml-python3.14-striprtf-0.0.33-dist \
  /nix/store/xy1sx4bdxnss7na1mhjjwj0fhyyar6xh-python3.13-llama-index-readers-s3-0.7.0-dist \
  /nix/store/w6a1yfxxqbqkdna5lhf0zvlrikx3bvfy-python3.14-credsweeper-1.19.3-dist \
  /nix/store/0hy7dfd5hb4dc1ldz76ywvpwpjvjh27l-python3.13-xknxproject-3.10.0-dist \
  /nix/store/j9nw3wkwjxiapzg4dw83b70ll9zhfrnw-python3.14-credsweeper-1.19.3 \
  /nix/store/3kzgvl23yr23y4p4w02b58sbd5gnwzbm-python3.13-llama-index-readers-s3-0.7.0 \
  /nix/store/7w7kgw04qhsvhcg9hdpf1kxfjy5qb73w-lue-0.5.0 \
  /nix/store/8yq6wjxjwvnwlksv1v2waycj8wc5ci7d-python3.14-striprtf-0.0.33 \
  /nix/store/aasl8syls8g1kfwmr1bi9m7345aw0ajl-python3.13-striprtf-0.0.33 \
  /nix/store/fn6b78vb35fygz9pymkm8amv0w8a3xa0-python3.14-xknxproject-3.10.0 \
  /nix/store/lyf3kn60k2jbws5613wiz68ys2skkpzm-python3.14-llama-index-readers-s3-0.7.0 \
  /nix/store/v4ba4b301spsryimy5h3vrvnj36s7vxl-python3.13-llama-index-readers-file-0.7.0 \
  /nix/store/0daw3abv771knzcg9z2fiwq7iypg91w9-python3.14-llama-index-readers-file-0.7.0 \
  /nix/store/ijd0slrb7h3g7r4snrssbldpngcpyydk-python3.13-striprtf-0.0.33-dist \
  /nix/store/jwmslq7q9nc88hx11pw39bagyalayhhm-python3.14-xknxproject-3.10.0-dist \
  /nix/store/3s4z020v0979miabq85hcmmk7hvcy5j5-python3.13-xknxproject-3.10.0 \
  /nix/store/h3x1j9q3lpw5w04ablhgav43j92ikwh6-python3.13-llama-index-readers-file-0.7.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/35h8wx8x7ldggf2wl8sl9gdcms31nnxv-homeassistant-test-knx-2026.10.2 \
  /nix/store/dxlrr41vdvs4r7yr4qf84ipj1dizhxaa-python3.14-striprtf-0.0.33 \
  /nix/store/s7nylf9vv5sjmkq0wvrar0la5b6203dx-python3.14-credsweeper-1.19.3 \
  /nix/store/wrhws5pdqfk385cc4p6y2wpjgp0pkcng-python3.13-credsweeper-1.19.3-dist \
  /nix/store/x48r48qhw1r9npvbrq9nhmg2jcsgf24k-python3.13-llama-index-readers-file-0.7.0-dist \
  /nix/store/l6lc0axgfb3fdvav8mwlgwbbl5ps0152-lue-0.5.0-dist \
  /nix/store/gkhr288gdpqf2rxzr5j4ys64yrnc5xq1-python3.14-llama-index-readers-file-0.7.0-dist \
  /nix/store/k8qqpn0cjpw36wchjklhrdk56hycfims-python3.14-credsweeper-1.19.3 \
  /nix/store/kwg6hrz0dl251xgsdlamrg0cl5r6f7xc-python3.14-striprtf-0.0.33-dist \
  /nix/store/1vyrjl8mpyf7vyfjxgsg2rl7zkckam72-python3.13-llama-index-readers-s3-0.7.0 \
  /nix/store/10fp4kjh87gjwrwl9kd9sdwm41z5cxvp-python3.13-xknxproject-3.10.0-dist \
  /nix/store/2rymagyrfnpwzgznlskmk77x46p8wi9j-lue-0.5.0 \
  /nix/store/z7clc9al27s1kq4cw166150sfgq85nwy-python3.14-llama-index-readers-s3-0.7.0-dist \
  /nix/store/97qixwha5xf9qvzwlrwj06s04xcrxxxi-python3.13-striprtf-0.0.33 \
  /nix/store/khk6ahsl6x45xxi0zfx13vsj6344piq9-python3.14-xknxproject-3.10.0-dist \
  /nix/store/5rz2g8rmrkaxj3i0z5nqpk68vghavlrh-python3.13-llama-index-readers-file-0.7.0 \
  /nix/store/kavlsqlpr8wr8rmk9fh3cv24apg7qcyw-python3.13-xknxproject-3.10.0 \
  /nix/store/69d3n87fja9c7glil9l52j3wvhq3rll2-python3.13-credsweeper-1.19.3 \
  /nix/store/0mhz10n55ngd5s8n4z8r9knjsh7x1vdf-python3.13-llama-index-readers-s3-0.7.0-dist \
  /nix/store/5w78zc4qg5b6vbhad95h21fxcpqd4j03-python3.14-llama-index-readers-s3-0.7.0 \
  /nix/store/2psms1n2n2bl6g9f018mbi2if58d85g7-python3.14-credsweeper-1.19.3-dist \
  /nix/store/nxnxw9b532piba0b87hgw6wcbmvf55m3-python3.14-xknxproject-3.10.0 \
  /nix/store/ic2ykf2pw6xqbbn41hzgp40r4pib4s4f-python3.14-credsweeper-1.19.3-dist \
  /nix/store/byd0cjafx5nbspr2f39pgb22qpfddgjw-python3.13-striprtf-0.0.33-dist \
  /nix/store/abmpi4iw2pbqyqyjjxaln65jnbyaj619-python3.14-llama-index-readers-file-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rrch38vnsjmazbadn0yma15nl7avs8x6-python3.14-credsweeper-1.19.3 \
  /nix/store/ab32jkzhkd75y5g1jcz7xznq6c9cxbrp-python3.13-credsweeper-1.19.3-dist \
  /nix/store/gjyz9qfrq38m9b89m4j2s2yp2iapxcs3-python3.14-llama-index-readers-file-0.7.0 \
  /nix/store/cdib5x2f2shbqwxwyxz7sgfnyhm2bcif-python3.14-llama-index-readers-s3-0.7.0-dist \
  /nix/store/psw6lza0xmpn0qp2b0f0djf7m2i1fwwd-python3.13-credsweeper-1.19.3 \
  /nix/store/mbyz23fv0bk5w58236y1dnmzhz0lcav8-python3.14-llama-index-readers-file-0.7.0-dist \
  /nix/store/dmwncyqi73925k5affqvjdlg1i7al9mw-python3.13-llama-index-readers-s3-0.7.0-dist \
  /nix/store/1imlamrrl3g19wj27z2rls7hm2xxilrk-python3.14-credsweeper-1.19.3-dist \
  /nix/store/2n825f1armxbcbr96jbahl2jq9w0gfcv-python3.14-llama-index-readers-s3-0.7.0 \
  /nix/store/v8wmfs9p3252snwkbg3ga6si2rmmkbp5-python3.14-credsweeper-1.19.3 \
  /nix/store/hlz4asx3fcxvaygfn3mgy4zk0llwsng3-python3.13-striprtf-0.0.33 \
  /nix/store/55hrnhvvakjkas3qda3waai97mxd8y05-python3.13-llama-index-readers-file-0.7.0 \
  /nix/store/1a3blfcnyq1jb037nmyhchdj6q1aqw6i-lue-0.5.0 \
  /nix/store/hw5f0qml7aijqv2hnksmkaigdajjrvxw-python3.13-xknxproject-3.10.0-dist \
  /nix/store/q0m56d0x0mx401mkqn89hqmi3195arqk-python3.14-credsweeper-1.19.3-dist \
  /nix/store/k39ddbbsl5087zv4vn7xqgy67brddfm6-python3.14-striprtf-0.0.33-dist \
  /nix/store/7clwdbd07679lw9naprmrqh3dvx56f2h-python3.13-striprtf-0.0.33-dist \
  /nix/store/0gklrfvac6gzv51p1sg8nkcmfhb0i8aq-lue-0.5.0-dist \
  /nix/store/qllrjbqsw4lj9wfa12p4f5ns47fhk6zl-python3.13-xknxproject-3.10.0 \
  /nix/store/ryh3x4xxd6828f58wg2xn41alxd79ba0-python3.13-llama-index-readers-s3-0.7.0 \
  /nix/store/9xwsym4sr85x9z6jacs9cpvns6bcfsjs-python3.14-xknxproject-3.10.0-dist \
  /nix/store/jwqr7sgps74cixsx5x68zp9fnq7cd13l-python3.14-xknxproject-3.10.0 \
  /nix/store/6aq40zks0xq109akcp5qh1cd2kbkxsvq-python3.13-llama-index-readers-file-0.7.0-dist \
  /nix/store/53f4zl0dz74ydk0qvsnw4bjjwxqy1i7d-python3.14-striprtf-0.0.33
```
---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- adscan

  :x: 1 package failed to build:

- newelle

  :white_check_mark: 13 packages built:

- credsweeper
- lue
- python313Packages.credsweeper
- python313Packages.striprtf
- python313Packages.llama-index-readers-file
- python313Packages.xknxproject
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-s3
- python314Packages.striprtf
- python314Packages.credsweeper
- python314Packages.xknxproject
- python313Packages.llama-index-readers-s3
- tests.home-assistant-components.knx

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- adscan

  :x: 1 package failed to build:

- newelle

  :white_check_mark: 13 packages built:

- credsweeper
- lue
- python313Packages.credsweeper
- python313Packages.llama-index-readers-file
- python313Packages.striprtf
- python313Packages.xknxproject
- python314Packages.credsweeper
- python313Packages.llama-index-readers-s3
- python314Packages.striprtf
- python314Packages.xknxproject
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-s3
- tests.home-assistant-components.knx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 12 packages built:

- credsweeper
- lue
- python313Packages.credsweeper
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-s3
- python313Packages.striprtf
- python313Packages.xknxproject
- python314Packages.credsweeper
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-s3
- python314Packages.striprtf
- python314Packages.xknxproject
