From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 0.3.58 -> 0.3.85
Date: Sat, 26 Jul 2025 12:16:26 +0000
Message-ID: <428586.c3121731575@nixpkgs.nixlore.dev>
In-Reply-To: <428586@nixpkgs.nixlore.dev>
References: <428586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428586#issuecomment-3121731575
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is currently failing with the following error:

```sh
error: Could not resolve: "@octokit/rest". Maybe you need to "bun install"?
    at /private/tmp/nix-build-opencode-0.3.78.drv-0/source/packages/opencode/src/cli/cmd/github.ts:6:25
error: builder for '/nix/store/dhnynswshnfnn31jsc5g8jvlsl64q2nn-opencode-0.3.78.drv' failed with exit code 1;
       last 18 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/f2hdh39p5dj8pxybz478ij2589cpadzv-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/3c7g4fhn28i7xpgvqxkvrj9lhisn3axn-local-models-dev.patch
       > patching file packages/opencode/src/provider/models-macro.ts
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > 24 |     "dist/extend.*",
       >          ^
       > warn: wildcard sideEffects are not supported yet, which means this package will be deoptimized
       >    at /private/tmp/nix-build-opencode-0.3.78.drv-0/source/node_modules/zod-openapi/package.json:24:5
       >
       > 6 | import { Octokit } from "@octokit/rest"
       >                             ^
       > error: Could not resolve: "@octokit/rest". Maybe you need to "bun install"?
       >     at /private/tmp/nix-build-opencode-0.3.78.drv-0/source/packages/opencode/src/cli/cmd/github.ts:6:25
       For full logs, run:
         nix log /nix/store/dhnynswshnfnn31jsc5g8jvlsl64q2nn-opencode-0.3.78.drv
```

I will be on holiday next week and will investigate this issue afterwards.
