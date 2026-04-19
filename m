From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prettier: 3.6.2 -> 3.8.1
Date: Sun, 19 Apr 2026 17:22:02 +0000
Message-ID: <511482.c4276423522@nixpkgs.nixlore.dev>
In-Reply-To: <511482@nixpkgs.nixlore.dev>
References: <511482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511482#issuecomment-4276423522
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


```
2026-04-19T16:25:56.3158973Z        >        … while calling the 'fetchTarball' builtin
2026-04-19T16:25:56.3159578Z        >          at /nix/store/s0dlrk4i0ikprk460fylljqkjfd7pznm-source/pkgs/by-name/pr/prettier/package.nix:81:11:
2026-04-19T16:25:56.3160091Z        >            80|
2026-04-19T16:25:56.3160333Z        >            81|     src = builtins.fetchTarball {
2026-04-19T16:25:56.3160604Z        >              |           ^
2026-04-19T16:25:56.3161562Z        >            82|       url = "https://registry.npmjs.org/@oxc-parser/${finalAttrs.pname}/-/${finalAttrs.pname}-${finalAttrs.version}.tgz";
2026-04-19T16:25:56.3162086Z        >
2026-04-19T16:25:56.3162627Z        >        error: access to URI 'https://registry.npmjs.org/@oxc-parser/binding-wasm32-wasi/-/binding-wasm32-wasi-0.99.0.tgz' is forbidden in restricted mode
2026-04-19T16:25:56.3163374Z        > Command exited with non-zero status 1
2026-04-19T16:25:56.3165753Z        > Chunk 00 on x86_64-linux done [1964320KB max resident, 0m 25.13ss elapsed] nix-env -f /nix/store/s0dlrk4i0ikprk460fylljqkjfd7pznm-source/ci/eval/chunk.nix --eval-system x86_64-linux --option restrict-eval true --option allow-import-from-derivation false --query --available --out-path --json --meta --show-trace --arg chunkSize 8000 --arg myChunk 00 --arg attrpathFile /nix/store/l9adqzsh4b81f3fn46ip84dbzyszn0nm-attrpaths-superset.json/paths.json --arg systems [ "x86_64-linux" ] --arg includeBroken false --argstr extraNixpkgsConfigJson {} -I /nix/store/s0dlrk4i0ikprk460fylljqkjfd7pznm-source -I /nix/store/l9adqzsh4b81f3fn46ip84dbzyszn0nm-attrpaths-superset.json/paths.json
2026-04-19T16:25:56.3168819Z        > Evaluation failed with exit code 1
```

Some guidance on how to resolve this would be much appreciated as "it builds on my device" be `true`, and no amount of web-searching on my end has so far exposed how to make `builtins.fetchTarball` happy here
