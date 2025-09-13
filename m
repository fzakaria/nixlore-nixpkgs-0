From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tbb_2022: 2022.1.0 -> 2022.2.0, clean up, fix macOS; tbb_2021: drop
Date: Sat, 13 Sep 2025 19:01:30 +0000
Message-ID: <442554.c3288738840@nixpkgs.nixlore.dev>
In-Reply-To: <442554@nixpkgs.nixlore.dev>
References: <442554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442554#issuecomment-3288738840
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`aarch64-darwin` regressions:

```
✔  create-builder  2025-09-13  https://hydra.nixos.org/build/307576303
✔  create-builder  2025-09-13  https://hydra.nixos.org/build/307576302
✔  libnixxml-unstable-2020-06-25  2025-09-12  https://hydra.nixos.org/build/307544886
✔  nixpkgs-manual  2025-09-12  https://hydra.nixos.org/build/307545245
✔  nixtract-0.3.0  2025-09-12  https://hydra.nixos.org/build/307545241
✔  python3.12-inequality-1.1.2  2025-09-12  https://hydra.nixos.org/build/307545584
✔  python3.12-mapclassify-2.10.0  2025-09-12  https://hydra.nixos.org/build/307545731
✔  python3.12-momepy-0.10.0  2025-09-12  https://hydra.nixos.org/build/307545743
✔  python3.13-inequality-1.1.2  2025-09-12  https://hydra.nixos.org/build/307546168
✔  python3.13-mapclassify-2.10.0  2025-09-12  https://hydra.nixos.org/build/307546307
✔  python3.13-momepy-0.10.0  2025-09-12  https://hydra.nixos.org/build/307546324
✔  sbomnix-1.7.3  2025-09-12  https://hydra.nixos.org/build/307546687
```

I omitted `darwin.linux-builder` since it requires doing Linux builds. Other failures look like test flakiness/sandbox issues/etc.
