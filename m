From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fflas-ffpack: detect OpenMP
Date: Sun, 29 Mar 2026 21:44:12 +0000
Message-ID: <504738.c4151149637@nixpkgs.nixlore.dev>
In-Reply-To: <504738@nixpkgs.nixlore.dev>
References: <504738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504738#issuecomment-4151149637
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks. Is it possible to import the main patch as well? You can either pass `excludes = [ "benchmarks/benchmark-sss..C" ];` to fetchpatch or just apply the patch as a whole, as I think no one will mind changing punctuation in a benchmark output.

Done! Thanks, I didn't know about the `excludes` argument to `fetchpatch`.

The patch didn't apply cleanly without excluding the change under `benchmarks/`.
