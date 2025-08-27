From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.llvmlite: 0.44.0 -> 0.45.0rc1; python313Packages.numba: 0.61.2 -> 0.62.0rc1
Date: Wed, 27 Aug 2025 21:43:37 +0000
Message-ID: <437152.c3229839192@nixpkgs.nixlore.dev>
In-Reply-To: <437152@nixpkgs.nixlore.dev>
References: <437152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437152#issuecomment-3229839192
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sent [a PR](https://github.com/librosa/librosa/pull/1977) upstream to `librosa` and patched here for now.

Remaining regressions:

```
✔  python3.12-pymatgen-2025.6.14  2025-08-27  https://hydra.nixos.org/build/306078269
✔  python3.12-scanpy-1.11.4  2025-08-25  https://hydra.nixos.org/build/306009391
✔  python3.12-sumo-2.3.12  2025-08-27  https://hydra.nixos.org/build/306078407
✔  python3.13-scanpy-1.11.4  2025-08-25  https://hydra.nixos.org/build/306010085
```

These are all downstream of `scanpy`.
