From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.microsoft-kiota-serialization-multipart: 1.18.0 -> 1.19.0
Date: Fri, 04 Dec 2026 21:50:02 +0000
Message-ID: <597433.c7425197884@nixpkgs.nixlore.dev>
In-Reply-To: <597433@nixpkgs.nixlore.dev>
References: <597433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597433#issuecomment-7425197884
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6c44435`](https://github.com/Defelo/nixpkgs-review-gha/commit/6c44435108bc2248e80d85effc2071e00292c861))

Command: `nixpkgs-review pr 597433`
Commit: [`fbfd467403b087b4567080a0478cf6380738d1b1`](https://github.com/NixOS/nixpkgs/commit/fbfd467403b087b4567080a0478cf6380738d1b1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fbfd467403b087b4567080a0478cf6380738d1b1..pull/597433/head))
Merge: [`df10f5e885fede7193b9fd3bd9bf562d8a82be6a`](https://github.com/NixOS/nixpkgs/commit/df10f5e885fede7193b9fd3bd9bf562d8a82be6a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47424050995/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cybw97iqmrkpzn7ykba6plpb0w6r20vh-python3.14-parsedmarc-11.0.4 \
  /nix/store/5vn9vqyl9li660f5jr0wib59n4kjhays-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/b3gbzncbppw3q8ba3bqcssnvv814kqd9-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/ml83w1dnallqjz0qkylmwa7fpysj82wy-python3.14-parsedmarc-11.0.4 \
  /nix/store/95qmf5ibvny12kl8jh4bxv8crg56md8q-prowler-5.53.0-dist \
  /nix/store/m7pqm8hgyz9z2fhnby0y68illdgzrm8f-prowler-5.53.0 \
  /nix/store/fszqacdk2wfm99869imsas9yxw36m0ac-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/dssxnr5j8hr8fzqqhmqkvwblayz6qikb-python3.14-mailsuite-2.3.7-dist \
  /nix/store/6jghb8naj2pa4ma702zdkidx9m1wylfx-python3.14-msgraph-sdk-1.67.0-dist \
  /nix/store/gkz62p0vlslh9cysbrizy9bbr939sld1-python3.13-microsoft-kiota-serialization-multipart-1.19.0 \
  /nix/store/vwd9hd9fkyngz2j9d34hc0cn6a3rsk4j-python3.13-msgraph-sdk-1.67.0 \
  /nix/store/3yrl3na9k57lpf41pv4qsl8axwbwfj3y-python3.13-mailsuite-2.3.7-dist \
  /nix/store/d7x64bxr6z1fg05db48450rnw0w724y2-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/by84g73i1i87smj7mhlzs2cfp1z3wk3i-python3.13-parsedmarc-11.0.4 \
  /nix/store/5c6hr18hvz3ba89wisd2ymnjqf055f58-python3.14-microsoft-kiota-serialization-multipart-1.19.0 \
  /nix/store/mz5jbsnhxj3qydqizjn9p9m4whn4577g-python3.13-mailsuite-2.3.7 \
  /nix/store/hi26vk3yj0x8ljny2fc8w4m1428h0lay-python3.14-mailsuite-2.3.7 \
  /nix/store/mwbb0y56amdd6bhm5jk08c9z8g17p00m-python3.13-microsoft-kiota-serialization-multipart-1.19.0-dist \
  /nix/store/l2lhggp3ihzmzaqdzjz4v8r6z1k82d2a-python3.14-microsoft-kiota-serialization-multipart-1.19.0-dist \
  /nix/store/i8gapaw9n6ydpyg6j78jsz7hlpbv5lfs-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/fb29yw6bl5shgkqqjhqvlkc65xfiz8rp-python3.13-msgraph-sdk-1.67.0-dist \
  /nix/store/jmwscxxzgl563x6glck0fvj3bigqp7kj-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/m0qqzxlx2m1mjfppxfvri9lhhp2s2pi0-python3.14-msgraph-sdk-1.67.0
```
---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- cartography

  :white_check_mark: 10 packages built:

- parsedmarc
- prowler
- python313Packages.mailsuite
- python313Packages.microsoft-kiota-serialization-multipart
- python313Packages.msgraph-sdk
- python313Packages.parsedmarc
- python314Packages.mailsuite
- python314Packages.microsoft-kiota-serialization-multipart
- python314Packages.msgraph-sdk
- python314Packages.parsedmarc
