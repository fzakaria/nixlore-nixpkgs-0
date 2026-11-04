From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse-unwrapped: 1.163.2 -> 1.164.2
Date: Wed, 04 Nov 2026 08:17:17 +0000
Message-ID: <580226.c6626067476@nixpkgs.nixlore.dev>
In-Reply-To: <580226@nixpkgs.nixlore.dev>
References: <580226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580226#issuecomment-6626067476
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 580226`
Commit: [`0437330afa8c4997aaa8ab539e54b76bf6ebf5e0`](https://github.com/NixOS/nixpkgs/commit/0437330afa8c4997aaa8ab539e54b76bf6ebf5e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0437330afa8c4997aaa8ab539e54b76bf6ebf5e0..pull/580226/head))
Merge: [`0df2325d666cfea2b0a14721f0b72116c8e106de`](https://github.com/NixOS/nixpkgs/commit/0df2325d666cfea2b0a14721f0b72116c8e106de)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41796697224/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lalmsfsmwj8ai157xvx01dvlzzq2qkv4-matrix-synapse-1.164.2-dist \
  /nix/store/j6jsik9f5xiy6c5smkda12vv72lfb08v-python3.14-matrix-synapse-shared-secret-auth-2.0.3-dist \
  /nix/store/rq1shyar3ra0y75wamiavig0jkbqwnqz-matrix-synapse-1.164.2 \
  /nix/store/q3k6i379la62gkhbp4bdm9pil8dqbyja-python3.14-matrix-synapse-shared-secret-auth-2.0.3 \
  /nix/store/pf740gl6lsmrij0khvayy0j1hnvn5hlf-python3.14-synapse-http-antispam-0.5.1-dist \
  /nix/store/pqhbdwczfn3v6p2z6synq7i8nlpbcwsm-python3.14-matrix-synapse-s3-storage-provider-1.7.0 \
  /nix/store/9fhqwbrv4bqrlzlrgzxhcqmp85djsfgn-python3.14-matrix-synapse-mjolnir-antispam-2.0.2 \
  /nix/store/zy188cm2r8fsmgbn3jlpb8f7b0qnqb1l-python3.14-matrix-synapse-ldap3-0.4.0-dist \
  /nix/store/x6wnn98grq1dswvhrjm1pwd7pn5m6r4v-python3.14-matrix-synapse-mjolnir-antispam-2.0.2-dist \
  /nix/store/0viajy9g3qsswssapj8qqniwfic783m5-python3.14-matrix-synapse-ldap3-0.4.0 \
  /nix/store/jbpfkvr7lgd4jcw1mxnfs9hrnm9y55n8-python3.14-synapse-http-antispam-0.5.1 \
  /nix/store/ls7vpprdc6xrbzj9qnd35ax85l5k5a9a-matrix-synapse-1.164.2 \
  /nix/store/mj7lwc3m6m5qfkglyh1i0wmprwq4pjg7-python3.14-matrix-synapse-s3-storage-provider-1.7.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hw6xwzg8by66xqfnvqn3s28d1a8x5s90-python3.14-matrix-synapse-ldap3-0.4.0 \
  /nix/store/k6b3sds4i27m4rhwly2j2fr79x9p7fc9-python3.14-matrix-synapse-mjolnir-antispam-2.0.2 \
  /nix/store/b5zqsilk8wi5gmrnvxkcb44dx8dc9jn3-python3.14-matrix-synapse-shared-secret-auth-2.0.3-dist \
  /nix/store/hbkmfwfdgzyb00k4rsjs6d3xd9vsiriy-python3.14-matrix-synapse-s3-storage-provider-1.7.0 \
  /nix/store/iv38ydyqkwfizrx5c9p43rr4z9qk1kyk-python3.14-matrix-synapse-ldap3-0.4.0-dist \
  /nix/store/sxq90nlnkc1hdhj4alz11bns1vc4bpb6-python3.14-synapse-http-antispam-0.5.1-dist \
  /nix/store/dnb8bnm4iyazzxsmjz4xal8543azbjis-python3.14-matrix-synapse-s3-storage-provider-1.7.0-dist \
  /nix/store/rb2hcv6ai4v3ydsg0cwdk7350vlwfghk-matrix-synapse-1.164.2 \
  /nix/store/gap34dmhawd5agz4mb7pgpgf1gkdpym0-python3.14-matrix-synapse-mjolnir-antispam-2.0.2-dist \
  /nix/store/hm7aq8frbzjqbdrrf99wx8gcddxi077r-matrix-synapse-1.164.2-dist \
  /nix/store/ilqs0n6hgx0panikw78dm3kl05vvr58j-python3.14-matrix-synapse-shared-secret-auth-2.0.3 \
  /nix/store/jciqxyfkgzyps3b98h3gzngyz7w6c3j3-python3.14-synapse-http-antispam-0.5.1 \
  /nix/store/fmzk4rc94zc6m3rrpmav91ymbz0rns79-matrix-synapse-1.164.2
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 7 packages built:

- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-unwrapped
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-ldap3

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 7 packages built:

- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-unwrapped
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
