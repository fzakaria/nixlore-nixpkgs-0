From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oku: use system oniguruma and fix build with gcc15
Date: Fri, 09 Jan 2026 08:55:31 +0000
Message-ID: <478324.c3727888081@nixpkgs.nixlore.dev>
In-Reply-To: <478324@nixpkgs.nixlore.dev>
References: <478324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478324#issuecomment-3727888081
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixos test is passing locally on `x86_64-linux`:

```shellSession
nix-build -A nixosTests.oku
```
```shellSession
nix build github:eljamm/nixpkgs/fix/oku#nixosTests.oku -L
```
