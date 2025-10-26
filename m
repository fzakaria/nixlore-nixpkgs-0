From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Sun, 26 Oct 2025 15:31:42 +0000
Message-ID: <452306.c3448632492@nixpkgs.nixlore.dev>
In-Reply-To: <452306@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#issuecomment-3448632492
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose current CI failure caused by PIE warning is unrelated to this work?
```
       > evaluation warning: The 'pie' hardening flag has been removed in favor of enabling PIE by default in compilers and should no longer be used. PIE can be disabled with the -no-pie compiler flag, but this is usually not necessary as most build systems pass this if needed. Usage of the 'pie' hardening flag will become an error in future.
       > evaluation warning: The 'pie' hardening flag has been removed in favor of enabling PIE by default in compilers and should no longer be used. PIE can be disabled with the -no-pie compiler flag, but this is usually not necessary as most build systems pass this if needed. Usage of the 'pie' hardening flag will become an error in future.
       > Chunk 00 on aarch64-darwin done [17217616KB max resident, 0m 35.94ss elapsed] nix-env -f /nix/store/1d8x5bzd3w4kfnlgsdrx8cnyp2j1np0h-source/ci/eval/chunk.nix --eval-system aarch64-darwin --option restrict-eval true --option allow-import-from-derivation false --query --available --out-path --json --show-trace --arg chunkSize 8000 --arg myChunk 00 --arg attrpathFile /nix/store/5q7574hah453aw5wiin8530hg75zfq0l-attrpaths-superset.json/paths.json --arg systems [ "aarch64-darwin" ] --arg includeBroken false -I /nix/store/1d8x5bzd3w4kfnlgsdrx8cnyp2j1np0h-source -I /nix/store/5q7574hah453aw5wiin8530hg75zfq0l-attrpaths-superset.json/paths.json
       > Nixpkgs on aarch64-darwin evaluated with warnings, aborting
       For full logs, run:
         nix log /nix/store/8psblsbp85q25mib9pb9rvb0ywgcpjhb-nixpkgs-eval-aarch64-darwin.drv
Error: Process completed with exit code 1.
```
