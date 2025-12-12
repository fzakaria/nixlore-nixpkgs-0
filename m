From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pylance: 0.39.0 -> 1.0.0
Date: Fri, 12 Dec 2025 23:49:17 +0000
Message-ID: <470252.c3648536953@nixpkgs.nixlore.dev>
In-Reply-To: <470252@nixpkgs.nixlore.dev>
References: <470252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470252#issuecomment-3648536953
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge @happysalada feel free to force-push if you know how to fix the `polars` update. It is currently broken:
```
Executing maturinBuildHook
/build/source/py-polars /build/source
maturinBuildHook flags: --jobs=64 --offline --target x86_64-unknown-linux-gnu --manylinux off --strip --release --out /build/source/dist --interpreter python3.13
💥 maturin failed
  Caused by: Can't find /build/source/py-polars/Cargo.toml (in /build/source/py-polars)
 ```
