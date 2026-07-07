From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.elevenlabs: 2.54.0 -> 2.56.0
Date: Tue, 07 Jul 2026 13:39:42 +0000
Message-ID: <539238.c4904436420@nixpkgs.nixlore.dev>
In-Reply-To: <539238@nixpkgs.nixlore.dev>
References: <539238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539238#issuecomment-4904436420
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 539238`
Commit: [`66790d1689baad2d13b0c26026240a6c93cccb73`](https://github.com/NixOS/nixpkgs/commit/66790d1689baad2d13b0c26026240a6c93cccb73) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/66790d1689baad2d13b0c26026240a6c93cccb73..pull/539238/head))
Merge: [`05999b6563af1d3eb58a79d968f5c81399e9520d`](https://github.com/NixOS/nixpkgs/commit/05999b6563af1d3eb58a79d968f5c81399e9520d)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28870234210/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/bm9jfamyxa7pgfw9pglnnc91zsa3vy65-python3.14-elevenlabs-2.56.0-dist \
  /nix/store/7vgjh7k9wx2sfmd64027cx9vs2bv1j8m-python3.13-elevenlabs-2.56.0 \
  /nix/store/nnlkyvxjdws4yxj4wjwk02sdspd8h6df-python3.14-elevenlabs-2.56.0 \
  /nix/store/53hh5hgjnj6888iana33z7m4lvyl1rjk-python3.13-elevenlabs-2.56.0-dist \
  /nix/store/g4isagjf0rmnyn36xiakhi2svmlkjpfb-homeassistant-test-elevenlabs-2026.6.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/py0y0ng4ssllmkgmpcw0gl4m0n7gjgh2-python3.14-elevenlabs-2.56.0 \
  /nix/store/f15fg7xikl571y84z9s4azh422qhnixj-python3.14-elevenlabs-2.56.0-dist \
  /nix/store/kn556yzjgyzqiwvwsg2hzx019zvgr7sd-python3.13-elevenlabs-2.56.0-dist \
  /nix/store/j9p66qjk5dnmjyq0p5yk47q18yk0sr3r-homeassistant-test-elevenlabs-2026.6.4 \
  /nix/store/8hrry1sg8wxwavz2v7x1aafcqjvx1j8v-python3.13-elevenlabs-2.56.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/6z0lhs93pnlmfzr6912y6xnah5ihbv7f-python3.13-elevenlabs-2.56.0 \
  /nix/store/mxycx7hg8c4fnr73hglj0mf0wy9c5351-python3.14-elevenlabs-2.56.0-dist \
  /nix/store/9911nniinpczl0cb390xz7sg44fzmh47-python3.13-elevenlabs-2.56.0-dist \
  /nix/store/bc6iij3hrb6rwypwmj3rvn6dv3j4qrjk-python3.14-elevenlabs-2.56.0
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- python313Packages.elevenlabs
- python314Packages.elevenlabs
- tests.home-assistant-components.elevenlabs

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- python313Packages.elevenlabs
- python314Packages.elevenlabs
- tests.home-assistant-components.elevenlabs

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.elevenlabs
- python314Packages.elevenlabs
