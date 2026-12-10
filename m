From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.microsoft-kiota-abstractions: 1.19.0 -> 1.19.1
Date: Thu, 10 Dec 2026 22:10:29 +0000
Message-ID: <600234.c7602147204@nixpkgs.nixlore.dev>
In-Reply-To: <600234@nixpkgs.nixlore.dev>
References: <600234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600234#issuecomment-7602147204
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 600234`
Commit: [`0109800dc5169b592195a86d065a4b75a4b79b3e`](https://github.com/NixOS/nixpkgs/commit/0109800dc5169b592195a86d065a4b75a4b79b3e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0109800dc5169b592195a86d065a4b75a4b79b3e..pull/600234/head))
Merge: [`77fd9eecbb3c4e2736f03e211fc0d1d71c1bb108`](https://github.com/NixOS/nixpkgs/commit/77fd9eecbb3c4e2736f03e211fc0d1d71c1bb108)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48656328373/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w8mj4qfyzpc53knbyv8mqjcr7x5v6qyg-python3.14-parsedmarc-11.0.4 \
  /nix/store/b9039wdla5iz4whfi0z2p0134dnwjd63-python3.13-msgraph-core-1.5.3 \
  /nix/store/1l338k93fnbpi7n5y270yymm91643rxz-python3.13-microsoft-kiota-http-1.18.0 \
  /nix/store/vdxb4j9fwrijdvvggiw8q785nkp3ybif-python3.14-microsoft-kiota-http-1.18.0-dist \
  /nix/store/i4wkr37qjxmyrxppba8ly6acb2ymvpz7-scoutsuite-5.14.0 \
  /nix/store/a41sldylk3sxrr7g3hvd654n9fnzaf2m-python3.14-microsoft-kiota-serialization-text-1.19.0-dist \
  /nix/store/grprh2dwcd7klwbb6qjjxlkw97jhgnar-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/0a1fypr854hh72nnwkkndrnc7ldks007-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/r361r0mcgwqa3qw1g6p3kn12rippnwpw-python3.14-microsoft-kiota-serialization-form-1.19.0 \
  /nix/store/1sylqkbs7i7461m6pd15nh8nqmqpwx3a-python3.13-microsoft-kiota-serialization-text-1.19.0-dist \
  /nix/store/hgqqh9glm3x7ch0ah2j6k54n1h0vgbpm-python3.13-microsoft-kiota-authentication-azure-1.19.0 \
  /nix/store/1y0fs9rydfqny6v454b5aclk3bfkb7f6-python3.14-parsedmarc-11.0.4 \
  /nix/store/af7ip00vlr0lqgjnkgc1fa6lhpgsww8f-prowler-5.54.0-dist \
  /nix/store/cp1jdap35n651p5q3bmf6cfxys0r99p4-prowler-5.54.0 \
  /nix/store/r47pm24rrbc8z0l8jppy4lq4jcv1p1ia-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/31sdy41l0sgadj3d22gphh9rq68i0m7f-python3.14-microsoft-kiota-serialization-json-1.19.0 \
  /nix/store/0n76csd3qr4v7v68rxb9bqdy7kljhfdc-python3.13-microsoft-kiota-serialization-text-1.19.0 \
  /nix/store/x9zpjdk855sx6j3g35ahqsdn9rys5nrl-python3.13-microsoft-kiota-abstractions-1.19.1 \
  /nix/store/b0450wzm43gch2rlrwc0krbc4qwiqjb5-python3.14-mailsuite-2.3.7-dist \
  /nix/store/d8cxgga5rcr5wj6fgmhdc454v1q5v78a-python3.14-msgraph-sdk-1.67.0-dist \
  /nix/store/zzmw3snb4pc1q84pyxld2npc3yl91f9h-python3.13-microsoft-kiota-serialization-multipart-1.19.0 \
  /nix/store/7fc5f49lgwkj9sv2zq2782lbya8k2z0a-scoutsuite-5.14.0-dist \
  /nix/store/j3ki40z72nh91hrxya31l50d61l695wv-python3.13-msgraph-sdk-1.67.0 \
  /nix/store/b8l918pckg23a3w03f1y27dqip6xz6hg-python3.14-microsoft-kiota-abstractions-1.19.1 \
  /nix/store/b56lcbpisql4nwpmj3fv1l3cpbf0ahzh-python3.13-microsoft-kiota-serialization-form-1.19.0-dist \
  /nix/store/zvaa6rkkw30ffmk3yp93n7zq85hi1gwy-python3.13-mailsuite-2.3.7-dist \
  /nix/store/kdrd8ag55p2imxngj6lalaswpzi4imlc-python3.14-microsoft-kiota-serialization-form-1.19.0-dist \
  /nix/store/dwpb7fqcay898h4hq0z59afgx55j1dss-python3.13-msgraph-core-1.5.3-dist \
  /nix/store/p8q9nkhqhi8p2lzhicy3wv5gx1vgqgs8-python3.13-microsoft-kiota-authentication-azure-1.19.0-dist \
  /nix/store/lrii0kpajszcsp60vi3r5wfj01dvs6lh-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/k24pvlajpb5x1s5s90kkc8cmhggid1ph-python3.13-microsoft-kiota-serialization-form-1.19.0 \
  /nix/store/9rim96xn876qfsmh7ma4p090nz36mayq-python3.13-parsedmarc-11.0.4 \
  /nix/store/02xkvqdjvh8krgm254mpw9v5ksc2gkc9-python3.13-microsoft-kiota-http-1.18.0-dist \
  /nix/store/j7gqg719qhcpc29yg8c54rq0q0fglg8h-python3.14-microsoft-kiota-serialization-multipart-1.19.0 \
  /nix/store/xfvj7hqa0s66i7phdbvxq22fkzgkihaq-python3.13-mailsuite-2.3.7 \
  /nix/store/a0ckfj1150ycjv2ggpar4cky515s9g3a-python3.14-microsoft-kiota-authentication-azure-1.19.0-dist \
  /nix/store/cv726kxnz3bqfrsv0c5f6fy2w1v6n3jq-python3.14-microsoft-kiota-authentication-azure-1.19.0 \
  /nix/store/lxr63s19zqsqjgpl18z2j23l3ircwyiq-python3.14-mailsuite-2.3.7 \
  /nix/store/1g6m6qs98x4w1i49hcfsc76zgq3pyi0b-python3.14-microsoft-kiota-abstractions-1.19.1-dist \
  /nix/store/jn7g818qk99lbg0q5hi8s6ylp1mvwd2k-python3.14-msgraph-core-1.5.3 \
  /nix/store/h2w7cphzqghynj9sgs5jfrx4wcr8avv0-python3.14-microsoft-kiota-http-1.18.0 \
  /nix/store/ml50sl6rnh48v3xy173xf3fvj6zpkq08-python3.14-microsoft-kiota-serialization-json-1.19.0-dist \
  /nix/store/5v3girvad9hzw6yv76bmirjw6dd6y83r-python3.13-microsoft-kiota-serialization-multipart-1.19.0-dist \
  /nix/store/mck90hkl97g9zvx2bn32bp8l5pvsdxws-python3.14-microsoft-kiota-serialization-multipart-1.19.0-dist \
  /nix/store/w5s3p4p8zqhf979f4sjzx6vyxdxwqwc7-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/b0gshg920ljcmy7lng5v3zmhdii93hhi-python3.13-msgraph-sdk-1.67.0-dist \
  /nix/store/bqjl1ad190a0lqxks5a8rdwnsjmlh835-python3.14-msgraph-core-1.5.3-dist \
  /nix/store/zcgcnf6kxgl3mmk0lkz7b971x1ilh1n4-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/wfmbkjmxvmgm8gf27ybxfdjv4798ga3h-python3.13-microsoft-kiota-abstractions-1.19.1-dist \
  /nix/store/iv3k9hv6xpa6c2i5sip3l4bwc4lyj5gv-python3.14-microsoft-kiota-serialization-text-1.19.0 \
  /nix/store/6rpbna75q8q4k63hd160mxrssklq8svi-python3.14-msgraph-sdk-1.67.0 \
  /nix/store/vsxc83b01fxbgymqc3icgs0spklgypr8-python3.13-microsoft-kiota-serialization-json-1.19.0 \
  /nix/store/4b8ypzrrh9jrl2kr7zbscax9lminaxxw-python3.13-microsoft-kiota-serialization-json-1.19.0-dist
```
---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- cartography

  :white_check_mark: 25 packages built:

- parsedmarc
- prowler
- python313Packages.mailsuite
- python313Packages.microsoft-kiota-abstractions
- python313Packages.microsoft-kiota-authentication-azure
- python313Packages.microsoft-kiota-http
- python313Packages.microsoft-kiota-serialization-form
- python313Packages.microsoft-kiota-serialization-json
- python313Packages.microsoft-kiota-serialization-multipart
- python313Packages.microsoft-kiota-serialization-text
- python313Packages.msgraph-core
- python313Packages.msgraph-sdk
- python313Packages.parsedmarc
- python314Packages.mailsuite
- python314Packages.microsoft-kiota-abstractions
- python314Packages.microsoft-kiota-authentication-azure
- python314Packages.microsoft-kiota-http
- python314Packages.microsoft-kiota-serialization-form
- python314Packages.microsoft-kiota-serialization-json
- python314Packages.microsoft-kiota-serialization-multipart
- python314Packages.microsoft-kiota-serialization-text
- python314Packages.msgraph-core
- python314Packages.msgraph-sdk
- python314Packages.parsedmarc
- scoutsuite
