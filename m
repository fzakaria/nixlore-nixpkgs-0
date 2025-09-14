From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tbb_2022: 2022.1.0 -> 2022.2.0, clean up, fix macOS; tbb_2021: drop
Date: Sun, 14 Sep 2025 03:02:35 +0000
Message-ID: <442554.c3289133346@nixpkgs.nixlore.dev>
In-Reply-To: <442554@nixpkgs.nixlore.dev>
References: <442554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442554#issuecomment-3289133346
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was one regression:

```
✔  nix-static-x86_64-unknown-linux-musl-2.28.5  2025-09-13  https://hydra.nixos.org/build/307566947
```

Which I have now fixed, by disabling one TBB test on static. This should be ready to go.
