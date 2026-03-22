From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.optimum-onnx: undo dependency relaxation
Date: Sun, 22 Mar 2026 13:39:14 +0000
Message-ID: <502151.c4106276567@nixpkgs.nixlore.dev>
In-Reply-To: <502151@nixpkgs.nixlore.dev>
References: <502151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502151#issuecomment-4106276567
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python package set creates one coherent solution with exactly one package version per library. This is because Python packages propagate dependencies, and we can only ever have a single package version on a `PYTHONPATH` without running into a conflict. This means that packages with the python package set are not allowed to depend on versioned packages.
