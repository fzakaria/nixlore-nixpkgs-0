From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tbb_2022: 2022.1.0 -> 2022.2.0, clean up, fix macOS; tbb_2021: drop
Date: Sat, 13 Sep 2025 18:58:10 +0000
Message-ID: <442554.c3288735647@nixpkgs.nixlore.dev>
In-Reply-To: <442554@nixpkgs.nixlore.dev>
References: <442554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442554#issuecomment-3288735647
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regressions vs. `nixos-unstable` on `aarch64-linux`:

```
✔  borders-plus-plus-0.50.0  2025-09-11  https://hydra.nixos.org/build/306917933
✔  hy3-hl0.50.0  2025-09-11  https://hydra.nixos.org/build/306917976
✔  hyprbars-0.50.0  2025-09-10  https://hydra.nixos.org/build/306917987
✔  hyprfocus-0.50.0  2025-09-10  https://hydra.nixos.org/build/306917960
✔  hyprspace-0-unstable-2025-07-16  2025-09-11  https://hydra.nixos.org/build/306917955
✔  hyprsplit-0.50.1  2025-09-10  https://hydra.nixos.org/build/306917971
✔  hyprtrails-0.50.0  2025-09-10  https://hydra.nixos.org/build/306917963
```

It’s all Hyprland stuff that looks unrelated to me. Still waiting on full results for `x86_64-linux` and `aarch64-darwin`.
