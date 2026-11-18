From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyngrok: 9.1.3 -> 9.1.4
Date: Wed, 18 Nov 2026 23:10:22 +0000
Message-ID: <589944.c6994345099@nixpkgs.nixlore.dev>
In-Reply-To: <589944@nixpkgs.nixlore.dev>
References: <589944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589944#issuecomment-6994345099
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589944`
Commit: [`846be743582fc21f848c8d0831e652ebb1b8ce8b`](https://github.com/NixOS/nixpkgs/commit/846be743582fc21f848c8d0831e652ebb1b8ce8b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/846be743582fc21f848c8d0831e652ebb1b8ce8b..pull/589944/head))
Merge: [`93b4f4f0108dae30708741ec4ea2baa6afd5c64e`](https://github.com/NixOS/nixpkgs/commit/93b4f4f0108dae30708741ec4ea2baa6afd5c64e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44381154825/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rsnk1h5n8i4h8zir4yzxy3kdwfbi257i-python3.14-kopf-1.45.1-dist \
  /nix/store/l773br8cqmnps3s04idkbm3pvhnlah26-python3.13-meshcat-0.3.2-dist \
  /nix/store/j6167mavscs4al05l8gl3jx4xcczh9n4-python3.14-twilio-9.13.0-dist \
  /nix/store/5wp8vmpj9cnakzq7xj71w0qvx9j3ymil-python3.13-pyngrok-9.1.4-dist \
  /nix/store/vac9yszl3vavapp61rbpy0nfhr3s51rs-homeassistant-test-twilio-2026.11.1 \
  /nix/store/sxdwa5nw94k7x4dprp30szg2sqw6gqyb-python3.13-kopf-1.45.1-dist \
  /nix/store/wb35lpwv8mjfn92y6znv7qbi9rm7i4ys-python3.14-pyngrok-9.1.4 \
  /nix/store/rg43gyp8gk1g45ldia1fjlc2y9qbpn87-python3.14-meshcat-0.3.2-dist \
  /nix/store/k4ivn7r7j1sd5w0iqaa88fp25jci0jwm-python3.13-twilio-9.13.0 \
  /nix/store/bq6z2l6x4123hd7ismbfdlghdlsf3dck-python3.13-pyngrok-9.1.4 \
  /nix/store/rnsni39pch1cx394rjicwaxar9d4z4ai-python3.13-meshcat-0.3.2 \
  /nix/store/ji39k4ylw1p6yg15li8m6am3p0ny73bd-python3.14-twilio-9.13.0 \
  /nix/store/gabaqx06nrkc0gqmw3dhispiyn7zyxhs-python3.14-meshcat-0.3.2 \
  /nix/store/phvl81m365nfjadgba4sv179hgj7v9py-python3.14-kopf-1.45.1 \
  /nix/store/l9jaw9i8h42yx4id6crikrlpp4rx2j70-python3.13-twilio-9.13.0-dist \
  /nix/store/y2hk8pninch6lxx5a5lva9qga5q9s2bn-python3.13-kopf-1.45.1 \
  /nix/store/rpan3s7cx9y5ibv27b8aa6r20bgvwkf6-python3.14-pyngrok-9.1.4-dist \
  /nix/store/mmaahkxlgmqka0mc3xc4sjyjb0s97nzj-authentik-2026.5.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/skggnrw1wf12qy31r0dwxx6pyhr04b6g-python3.13-kopf-1.45.1 \
  /nix/store/h3hq0qbd9yr1v0fw7hwpfv9rsc7kj51p-python3.14-twilio-9.13.0 \
  /nix/store/yzqynavyi7r8afhckx57xzlyaydcdi9d-authentik-2026.5.6 \
  /nix/store/p16p9xdn766y32lkabg3v0krw9pcaa1s-python3.14-kopf-1.45.1-dist \
  /nix/store/13q69dkr7n3wb6643rjbm3f1sh67fbnw-python3.14-pyngrok-9.1.4 \
  /nix/store/dav7gr3h1lgv1vgf9nw3iw26crhsyaz4-homeassistant-test-twilio-2026.11.1 \
  /nix/store/arwfhqwa8a51kcg83dn720lrpqixxdvc-python3.14-kopf-1.45.1 \
  /nix/store/90qgkyzglw51pbg3invmv8phl36aamw2-python3.13-twilio-9.13.0 \
  /nix/store/f4jz2an1jdffnm6ki5hka1zadic14ns7-python3.13-pyngrok-9.1.4-dist \
  /nix/store/zjq3h2xcdlcw81qkb0fvqb4qmqy2dpr0-python3.13-pyngrok-9.1.4 \
  /nix/store/nh6bih5rn98kk9yk40h1hv7n085nlypb-python3.13-kopf-1.45.1-dist \
  /nix/store/afq1fvi8aqjfb0cix89pphwg73kk38vk-python3.13-meshcat-0.3.2-dist \
  /nix/store/aqp2x8sjky5p7ivdn8ph0y9v30hwmm6y-python3.14-pyngrok-9.1.4-dist \
  /nix/store/y3x9y3y9yi8rji1v3h7wlyghn2fw4sni-python3.14-twilio-9.13.0-dist \
  /nix/store/91i283d942kvrdaqnd7nkz5f7q3dryzh-python3.13-twilio-9.13.0-dist \
  /nix/store/b7kcpki4vdg1klljapb3hmanbs4i43xn-python3.14-meshcat-0.3.2-dist \
  /nix/store/16595drn7pmlsllm302jgcn71b7yjpng-python3.13-meshcat-0.3.2 \
  /nix/store/0j4vz8z5413xlx09sf2qvv5ynyqvhrwc-python3.14-meshcat-0.3.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z67mmd1nwkzxrcpljmm3hsicqd88agsl-python3.13-twilio-9.13.0-dist \
  /nix/store/xk0w281wj6sj7yghyvhp5md5s10cnmhz-python3.13-pyngrok-9.1.4 \
  /nix/store/3s37c7maxk1kfkxg7iavjnp895dd91vg-python3.13-meshcat-0.3.2 \
  /nix/store/3bqxx1k9c2wif47axcbfjaf51kmp376j-python3.13-kopf-1.45.1 \
  /nix/store/q5s675jssmad0icrymd3yynkp8p04sv6-python3.13-pyngrok-9.1.4-dist \
  /nix/store/fs5dmx8jfbggz6z92ywzl63yd418yk0v-python3.14-twilio-9.13.0-dist \
  /nix/store/cb5cyz9j61khf028pipybgvcd5c98b0l-python3.14-meshcat-0.3.2-dist \
  /nix/store/bh2j591li3sgh5krzzvk5qm2p93rhs4i-python3.14-pyngrok-9.1.4 \
  /nix/store/3ymnabbmwnccdp2g68mmdddwb7k7jl22-python3.14-meshcat-0.3.2 \
  /nix/store/71nm531gflgqqblz9jbdm8jrnw796dqd-python3.14-twilio-9.13.0 \
  /nix/store/0xcmdy1d687208dnxklwy742gl8rq4sl-python3.14-pyngrok-9.1.4-dist \
  /nix/store/1958x5fdr3csp4kafvy7zc4kisl5viy9-python3.14-kopf-1.45.1-dist \
  /nix/store/0nczp062qvj2glv8815jrm50xncb9akh-python3.13-twilio-9.13.0 \
  /nix/store/9n2ghapkiwj76zinzb6l92bii8x8c20p-python3.13-meshcat-0.3.2-dist \
  /nix/store/mvck4r8r9jj7vb6ivf4y1k1mx1nc2z3i-python3.13-kopf-1.45.1-dist \
  /nix/store/gzfcasfjs9innbh6lasgfs8vrjwxammz-python3.14-kopf-1.45.1
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- python313Packages.meshcat
- python313Packages.pyngrok
- python313Packages.kopf
- python313Packages.twilio
- python314Packages.kopf
- python314Packages.pyngrok
- python314Packages.meshcat
- python314Packages.twilio
- tests.home-assistant-components.twilio
- authentik

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- python313Packages.meshcat
- python313Packages.pyngrok
- python313Packages.kopf
- python313Packages.twilio
- python314Packages.meshcat
- python314Packages.pyngrok
- python314Packages.kopf
- python314Packages.twilio
- tests.home-assistant-components.twilio
- authentik

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- python313Packages.kopf
- python313Packages.meshcat
- python313Packages.pyngrok
- python313Packages.twilio
- python314Packages.kopf
- python314Packages.meshcat
- python314Packages.pyngrok
- python314Packages.twilio
