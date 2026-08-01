From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: sage-tests take too long to run (24+ hrs) on aarch64-darwin
Date: Sat, 01 Aug 2026 18:09:00 +0000
Message-ID: <545650.c5152719174@nixpkgs.nixlore.dev>
In-Reply-To: <545650@nixpkgs.nixlore.dev>
References: <545650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545650#issuecomment-5152719174
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@t0yv0 For the matrix_double_dense.pyx test, I'd just relax the tolerance to `1e-14`, to match tolerances in nearby tests. If that works, can you submit an upstream PR, perhaps referencing sagemath/sage#37043? For multi_polynomial_singular.pyx, I've submitted an upstream PR and imported the change into Nixpkgs in #548147.
