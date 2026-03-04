From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-web: 0.6.25 -> 0.6.26-unstable-2026-03-01
Date: Wed, 04 Mar 2026 10:16:58 +0000
Message-ID: <494140.c3996565850@nixpkgs.nixlore.dev>
In-Reply-To: <494140@nixpkgs.nixlore.dev>
References: <494140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494140#issuecomment-3996565850
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494140`
Commit: [`51a19a152008c15d50d86ad6e9104981497781df`](https://github.com/NixOS/nixpkgs/commit/51a19a152008c15d50d86ad6e9104981497781df) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/51a19a152008c15d50d86ad6e9104981497781df..pull/494140/head))
Merge: [`daad5465b9ce76c140331f87dabf8e5c071e083e`](https://github.com/NixOS/nixpkgs/commit/daad5465b9ce76c140331f87dabf8e5c071e083e)

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/22664772321

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-494140-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/5zj0vrgf64d0agmjq9cqvshig4j3nxlj-calibre-web-0.6.26-unstable-2026-03-01 \
  /nix/store/pv7fdjc4brlvdamh2r3fx5qnqg8v7bbf-calibre-web-0.6.26-unstable-2026-03-01-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-494140-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/w1q90hv4faldq96k34avfai6fbp8nhvh-calibre-web-0.6.26-unstable-2026-03-01 \
  /nix/store/wr2zwgzxy176b3hh55h0k3mm2hvadkwf-calibre-web-0.6.26-unstable-2026-03-01-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-494140-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/b2xh82swcn5csxsqi89c8rar9ashjygi-calibre-web-0.6.26-unstable-2026-03-01 \
  /nix/store/wc7ym6f4cnq7y2dg9mc46d2yvrqpq800-calibre-web-0.6.26-unstable-2026-03-01-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- calibre-web
- calibre-web.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- calibre-web
- calibre-web.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- calibre-web
- calibre-web.dist
