From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: 0.27.1 -> 0.28.0
Date: Thu, 26 Feb 2026 00:55:09 +0000
Message-ID: <492298.c3963195255@nixpkgs.nixlore.dev>
In-Reply-To: <492298@nixpkgs.nixlore.dev>
References: <492298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492298#issuecomment-3963195255
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've disabled parallel installing

```
2026-02-25T22:51:23.4316472Z edopro> make: Leaving directory '/build/source/build'
2026-02-25T22:51:23.4351013Z edopro> buildPhase completed in 1 minutes 43 seconds
2026-02-25T22:51:23.4358204Z edopro> Running phase: installPhase
2026-02-25T22:51:23.4416948Z edopro> cp: cannot stat 'bin/arm64/release/ygoprodll': No such file or directory
2026-02-25T22:51:23.5371645Z error: Cannot build '/nix/store/rrhqzvzaga7hw3ks9lm2hwsyjg0gyy6q-edopro-41.0.2.drv'.
```
