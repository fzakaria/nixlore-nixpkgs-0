From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.logfire: 4.6.0 -> 4.37.0
Date: Tue, 14 Jul 2026 14:44:58 +0000
Message-ID: <541808.c4970499939@nixpkgs.nixlore.dev>
In-Reply-To: <541808@nixpkgs.nixlore.dev>
References: <541808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541808#issuecomment-4970499939
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 541808`
Commit: [`03be82e837d04aaf5c6e74334149137e6ec0409c`](https://github.com/NixOS/nixpkgs/commit/03be82e837d04aaf5c6e74334149137e6ec0409c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/03be82e837d04aaf5c6e74334149137e6ec0409c..pull/541808/head))
Merge: [`9a0e104eda237127f9287427425a99e01ae3535c`](https://github.com/NixOS/nixpkgs/commit/9a0e104eda237127f9287427425a99e01ae3535c)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/29341534494/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/d7ar5b5dib784snb4gj5ijdkr39hdgbg-python3.14-withings-sync-6.0.2 \
  /nix/store/6ml2wvd18h2larjq38glaakx7jqyqkk8-garmindb-3.8.0 \
  /nix/store/5nrzn8xc5z576v4dxmqfr4im42vcjf47-python3.13-pydantic-graph-2.8.0 \
  /nix/store/yy2b4rng3gkfsnxvdghpwfi6bchw8i6w-python3.13-withings-sync-6.0.2-dist \
  /nix/store/2crhi8lalrb96njvlk4c9ic2fvzg23gc-python3.13-garth-0.8.0-dist \
  /nix/store/aj2yz772xz1jgdxnp14vf4c762a89hml-python3.13-logfire-4.37.0 \
  /nix/store/hk5v0jyzpb7dkc4qx3c7sa5l78lqddd3-lasuite-docs-5.3.0-dist \
  /nix/store/zqwvlvfpava7236aycd6q0avclvc9ch7-python3.13-codecarbon-3.2.8-dist \
  /nix/store/g4083y3267cffzxhmcnvmvqdlp51ccfp-python3.13-codecarbon-3.2.8 \
  /nix/store/n9rp9lw1pm2arlprpwzf6mwyq4hsv95x-python3.14-garminconnect-0.3.6-dist \
  /nix/store/qi1rd464rx69zvgw66a0dbwpmy0gc127-python3.14-pydantic-graph-2.8.0 \
  /nix/store/8rfqg8wfmnncqipk3i3h3carydcsawgz-python3.13-pydantic-ai-slim-2.8.0-dist \
  /nix/store/f3ijf374yxm0w84x7y7s3x9dqc6mkv5y-python3.14-garth-0.8.0-dist \
  /nix/store/42y2b2ix698r4dw7zhl5hs5dcr9h8f64-python3.14-garmin-grafana-0.5.0 \
  /nix/store/ybsk32h8gc448in9frmj9cg5yll29lgi-python3.14-pytorch-bench-0-unstable-2025-05-05-dist \
  /nix/store/jldbrsfm81ydnh38k05zcdq2fpwmlhkz-python3.13-pytorch-bench-0-unstable-2025-05-05-dist \
  /nix/store/1mdhcrfywbw515zlpiwgfvgfc61p6rga-python3.14-garminconnect-0.3.6 \
  /nix/store/kglb31zfgnnf4shm2hblp45r0vgvmgic-python3.14-garmin-grafana-0.5.0-dist \
  /nix/store/5yx7gsam90jy55yfalv8n9v53lj8z23f-python3.14-codecarbon-3.2.8 \
  /nix/store/rbp5gjfcm3b1bwcgm7ffs80f1v2f74bg-python3.14-logfire-4.37.0 \
  /nix/store/20hifrspj461pgr14nlb2wzkcc8z3w38-python3.14-codecarbon-3.2.8-dist \
  /nix/store/37xvdh379hyfj7h0p0cw10yfnhvxnij3-python3.13-withings-sync-6.0.2 \
  /nix/store/3m7bjqbjlaizdykvi7nlavdqbfq74xrs-python3.14-logfire-api-4.37.0-dist \
  /nix/store/v2f4czgbw4v1jlccvx0vna0phgrd8za0-python3.14-pydantic-ai-slim-2.8.0 \
  /nix/store/lw944sggy2dcwgvsr9sqm62yks4m1vwk-python3.14-pydantic-ai-slim-2.8.0-dist \
  /nix/store/22qpvr6v6jp45y3zbxdb6dp0bb5sphlf-python3.13-logfire-api-4.37.0-dist \
  /nix/store/nh1bzy7irfbg4w13m3rldp4i5h8k57jz-python3.14-withings-sync-6.0.2-dist \
  /nix/store/xha93mraz03n5yvbbdxb033daslyyqg3-python3.13-logfire-api-4.37.0 \
  /nix/store/43ii5wandpby728p6lzj3d7iln5s3q76-python3.13-pydantic-graph-2.8.0-dist \
  /nix/store/8d4hy66gi81zzk2lynzgihb058s5yy5w-python3.13-garminconnect-0.3.6 \
  /nix/store/i5sr69pnwrzs8vf4vbsl98g807w9cdpw-python3.13-logfire-4.37.0-dist \
  /nix/store/wsf93vj4rki035gkbmphbjxviwxm2av4-python3.13-garminconnect-0.3.6-dist \
  /nix/store/zszg6vmv6gdv97bgzs2b26vqs3ifmhp0-python3.13-pytorch-bench-0-unstable-2025-05-05 \
  /nix/store/c7qw1j1s2dmbvn2vz5kvn41j22s9vaqr-python3.13-pydantic-ai-slim-2.8.0 \
  /nix/store/1mywi3zs99xgh37zwnw2icnrfizvn9aa-garmindb-3.8.0-dist \
  /nix/store/j9j03bhqnyhxfhwf7jrfwsrf426qbzkg-python3.14-pydantic-graph-2.8.0-dist \
  /nix/store/4rnby45ncgrlc7k10gbm138a2glg3da1-adscan-9.2.1 \
  /nix/store/1vja9j9gq3mvwr9blv85knkandk05xwg-python3.14-garth-0.8.0 \
  /nix/store/h1zkwp80fmnkc9g77mdraz6w784z0wg0-adscan-9.2.1-dist \
  /nix/store/ndr2pkmh5xm0iq4b34s51wx2vj46d4v4-lasuite-docs-5.3.0 \
  /nix/store/51blj93cl5jwrzli4chac0kj82j2nl7c-python3.14-pytorch-bench-0-unstable-2025-05-05 \
  /nix/store/bacxigs5qnqv4v695kzjgvmxvjnn8ngc-python3.14-logfire-api-4.37.0 \
  /nix/store/2z5wa3kj1qq1zaabzd20bhdbqpgnjqnk-python3.14-logfire-4.37.0-dist \
  /nix/store/ai0g77nb27ryrgwkb93qd1dqz138v4rm-python3.13-garth-0.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7mwlri6z8ya6bpkfq18a3kpjb2na5wgp-python3.13-pydantic-ai-slim-2.8.0-dist \
  /nix/store/zql7ypgi6pn0v5a3qgay2la0688ycrkp-python3.13-garminconnect-0.3.6-dist \
  /nix/store/jr47zp0qqxdnrcy8v6y8fglkhcdx47af-python3.14-withings-sync-6.0.2-dist \
  /nix/store/w4x3yx2bpv1mvp39phvhq238zrjvc6af-python3.14-garth-0.8.0 \
  /nix/store/akjpabnmbqgsw0pr84yr60h48kfk359q-python3.13-logfire-4.37.0 \
  /nix/store/wshl2mkxghh43gfqy17f64mva2d9c1i2-python3.13-pytorch-bench-0-unstable-2025-05-05 \
  /nix/store/pbrz8inalirz79zwk90db7r67w1ydygp-python3.14-withings-sync-6.0.2 \
  /nix/store/qznd5mdxcrc8y605yl5rrblimnydr6h1-python3.13-withings-sync-6.0.2 \
  /nix/store/x7cbi2vljxpmhz145inba751mz9zx5j8-python3.13-withings-sync-6.0.2-dist \
  /nix/store/j3za9w5vj7ghrsaakxa0khcqif4xvc2g-python3.14-pytorch-bench-0-unstable-2025-05-05 \
  /nix/store/3qk9hpslkss2d34hk0aav9ngh2a6dpwk-python3.14-garminconnect-0.3.6-dist \
  /nix/store/vlpmc19faqdwvncpxnym654drmydayan-garmindb-3.8.0 \
  /nix/store/wvrb23qzb0syr0w6ax2y6ipc1kkqfdng-python3.14-logfire-4.37.0-dist \
  /nix/store/xi9c3j9zgzr1g5mpix45cmf2v1dwrzbf-python3.14-pydantic-ai-slim-2.8.0-dist \
  /nix/store/1l8yijqb107f4lsdd4k9s133k9ppqgn5-python3.14-garth-0.8.0-dist \
  /nix/store/11gi2i0gg9chcy6xhmjp1kz8an0c58ix-python3.14-codecarbon-3.2.8 \
  /nix/store/fiasc06xggn90d1c197qfdi2yk74l7j5-python3.14-pydantic-graph-2.8.0-dist \
  /nix/store/wvyrhc7kfrcmwlx36kx32w5gdvnv3f9b-python3.14-logfire-4.37.0 \
  /nix/store/wsf6rd2rlxmbif8f49kxg8h5inndcsmd-python3.13-codecarbon-3.2.8-dist \
  /nix/store/ny8dpj9bzym25nygbcd6ci6sk48h6a74-python3.13-garminconnect-0.3.6 \
  /nix/store/zxv29zkfyw52b470rjy8c5diskc113sy-python3.13-logfire-4.37.0-dist \
  /nix/store/apc1w7whgvs2dvk8q2xnds0l2icssi91-python3.14-garminconnect-0.3.6 \
  /nix/store/gqimr4pn6b9rp88vqf10kc41jbf6j28x-python3.14-logfire-api-4.37.0 \
  /nix/store/qgxs2mm64l1ffvgqa2h10qmwvvnc58mc-python3.13-garth-0.8.0 \
  /nix/store/w5zh1kd89bwqr3in808dl427jsi7kpyb-python3.13-pydantic-graph-2.8.0 \
  /nix/store/igjka8c8j7qs8vhamvhmqx1lc7szjkh6-python3.13-logfire-api-4.37.0-dist \
  /nix/store/n5giany74n7bcxdq5q4a8zn0k5hsynlz-python3.14-pydantic-graph-2.8.0 \
  /nix/store/4jg3h90b27ba7b4n81m5a7dybx4rj80j-python3.14-codecarbon-3.2.8-dist \
  /nix/store/1bvgbiyhf4433yv5kzh3q4d448ca483m-python3.13-pydantic-ai-slim-2.8.0 \
  /nix/store/p3v9jv8z0f0i4pffsp1jxwzk6l8c2da5-python3.13-pydantic-graph-2.8.0-dist \
  /nix/store/ynf25c32jw67lsfnxzgc1lk8jd1sncn2-python3.14-pytorch-bench-0-unstable-2025-05-05-dist \
  /nix/store/x0gqhgpqp36yifw42h1lm3n6mnj6g8rs-garmindb-3.8.0-dist \
  /nix/store/kw5fpd2vw6xxb6qwy941731b41mgfsbw-python3.13-garth-0.8.0-dist \
  /nix/store/gk4ir1jmxw0idx31zvcg8afqb2aawxd2-python3.14-pydantic-ai-slim-2.8.0 \
  /nix/store/kc6pvkqmx0ckqy7y3hahhnk3ln7yg6md-python3.13-pytorch-bench-0-unstable-2025-05-05-dist \
  /nix/store/qjy2pin6jmhkwggzbkqklxkia81lnf28-python3.13-codecarbon-3.2.8 \
  /nix/store/vmyccqnxf0i0wbnalwh6dh5ip6k3dn8h-python3.13-logfire-api-4.37.0 \
  /nix/store/44lnwrmgvgmcjp76n054plmx9ngla1m2-python3.14-logfire-api-4.37.0-dist
```
---
### `x86_64-linux`
:white_check_mark: 22 packages built:

- adscan
- garmin-grafana
- garmindb
- lasuite-docs
- python313Packages.codecarbon
- python313Packages.garminconnect
- python313Packages.garth
- python313Packages.logfire
- python313Packages.logfire-api
- python313Packages.pydantic-ai-slim
- python313Packages.pydantic-graph
- python313Packages.pytorch-bench
- python313Packages.withings-sync
- python314Packages.codecarbon
- python314Packages.garminconnect
- python314Packages.garth
- python314Packages.logfire
- python314Packages.logfire-api
- python314Packages.pydantic-ai-slim
- python314Packages.pydantic-graph
- python314Packages.pytorch-bench
- python314Packages.withings-sync

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 19 packages built:

- garmindb
- python313Packages.codecarbon
- python313Packages.garminconnect
- python313Packages.garth
- python313Packages.logfire
- python313Packages.logfire-api
- python313Packages.pydantic-ai-slim
- python313Packages.pydantic-graph
- python313Packages.pytorch-bench
- python313Packages.withings-sync
- python314Packages.codecarbon
- python314Packages.garminconnect
- python314Packages.garth
- python314Packages.logfire
- python314Packages.logfire-api
- python314Packages.pydantic-ai-slim
- python314Packages.pydantic-graph
- python314Packages.pytorch-bench
- python314Packages.withings-sync
