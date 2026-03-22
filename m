From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.optimum-onnx: undo dependency relaxation
Date: Sun, 22 Mar 2026 10:00:14 +0000
Message-ID: <502151.c4105924048@nixpkgs.nixlore.dev>
In-Reply-To: <502151@nixpkgs.nixlore.dev>
References: <502151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502151#issuecomment-4105924048
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that this import statement:
```
ImportError: cannot import name 'AutoModelForVision2Seq' from 'transformers'
```
can be patched to work with `transformers` 5. You'll be able to find similar examples in nixpkgs.
