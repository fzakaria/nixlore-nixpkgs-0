From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.optimum-onnx: undo dependency relaxation
Date: Sun, 22 Mar 2026 10:52:27 +0000
Message-ID: <502151.c4105992375@nixpkgs.nixlore.dev>
In-Reply-To: <502151@nixpkgs.nixlore.dev>
References: <502151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502151#issuecomment-4105992375
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion since `optimum-onnx` put a restriction on the version of the transformers package. All packages depending on `optimum-onnx` should also use transformers_4. I'd say if someone wants to use newer versions of transformers they should avoid using `optimum-onnx` or urge for an update. After searching through nixpkgs I also believe that doing this is quite feasible. So I would rather update the PR to fix all packages that depend on both `transformers` and  `optimum-onnx` and replace it with `transformer_4`.

I hope that my argument can be considered. Even after repeated consideration I think that this is the correct way of handling this, so I don't feel inclined to take the PR back.
