From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.quackosm: init at 0.8.2; python312Packages.{pyarrow-ops,parametrization,geohash}, geoarrow-c: init
Date: Sun, 21 Jul 2024 18:32:42 +0000
Message-ID: <328819.c2241736449@nixpkgs.nixlore.dev>
In-Reply-To: <328819@nixpkgs.nixlore.dev>
References: <328819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328819#issuecomment-2241736449
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sikmir I think 
```py
  cargoDeps = rustPlatform.importCargoLock {
    lockFile = "${src}/python/core/Cargo.lock";
  };
```
is causing an IFD? ofborg seems angry about it, any idea to solve this?
