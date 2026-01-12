From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kyverno-chainsaw: 0.2.13 -> 0.2.14
Date: Mon, 12 Jan 2026 22:02:53 +0000
Message-ID: <468922.c3740723287@nixpkgs.nixlore.dev>
In-Reply-To: <468922@nixpkgs.nixlore.dev>
References: <468922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468922#issuecomment-3740723287
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason I'm getting `sha256-wHwjcpcum3ByBGYUxJ38Qi0RliQUmAIBYmE7t3gEonI=` for the `src.hash` so this fails to build locally against NixOS/nixpkgs@5912c1772a44e31bf1c63c0390b90501e5026886, for example.
```bash
λ nix-prefetch-github --nix kyverno chainsaw --rev v0.2.14
let
  pkgs = import <nixpkgs> {};
in
  pkgs.fetchFromGitHub {
    owner = "kyverno";
    repo = "chainsaw";
    rev = "56496eccfcf62324aeadff8ad79ffcf81f6d1959";
    hash = "sha256-wHwjcpcum3ByBGYUxJ38Qi0RliQUmAIBYmE7t3gEonI=";
  }
```
