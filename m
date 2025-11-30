From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matio: 1.5.28 -> 1.5.29
Date: Sun, 30 Nov 2025 23:26:45 +0000
Message-ID: <462024.c3593835958@nixpkgs.nixlore.dev>
In-Reply-To: <462024@nixpkgs.nixlore.dev>
References: <462024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462024#issuecomment-3593835958
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462024`
Commit: `5e4a17d7ef76252ce7299354c29a4fc57a7051d1`

---
### `x86_64-linux`

  :fast_forward: 12 packages marked as broken and skipped:

- haskellPackages.casadi-bindings
- haskellPackages.casadi-bindings-control
- haskellPackages.casadi-bindings-control.doc
- haskellPackages.casadi-bindings-core
- haskellPackages.casadi-bindings-core.doc
- haskellPackages.casadi-bindings-ipopt-interface
- haskellPackages.casadi-bindings-ipopt-interface.doc
- haskellPackages.casadi-bindings-snopt-interface
- haskellPackages.casadi-bindings-snopt-interface.doc
- haskellPackages.casadi-bindings.doc
- haskellPackages.dynobud
- haskellPackages.dynobud.doc

  :x: 5 packages failed to build:

- mathematica
- mathematica-cuda
- mathematica-webdoc
- mathematica-webdoc-cuda
- pingvin-share.backend

  :white_check_mark: 142 packages built:

- aligator
- aligator.doc
- bluesky-pds
- btc-rpc-explorer
- casadi
- chatd
- copyparty-full-buggy
- copyparty-full-buggy.dist
- copyparty-most
- copyparty-most.dist
- crocoddyl
- crocoddyl.doc
- documenso
- docuseal
- ente-desktop
- factoriolab
- faircamp
- fastmail-desktop
- gancio
- gnss-sdr
- haskellPackages.casadi-bindings-internal
- haskellPackages.casadi-bindings-internal.doc
- haskellPackages.gi-vips
- haskellPackages.gi-vips.doc
- iio-oscilloscope
- imaginary
- imgproxy
- immich
- labplot
- lemmy-ui
- librechat
- mastodon
- matio
- mim-solvers
- ndcurves
- ndcurves.doc
- netlify-cli
- nip2
- nixpkgs-manual
- opencloud
- photoprism
- pingvin-share.frontend
- pinocchio
- pinocchio.doc
- pleroma
- previewqt
- proxsuite
- proxsuite.doc
- psitransfer
- python312Packages.aerosandbox
- python312Packages.aerosandbox.dist
- python312Packages.aligator
- python312Packages.aligator.doc
- python312Packages.casadi
- python312Packages.crocoddyl
- python312Packages.crocoddyl.doc
- python312Packages.example-robot-data
- python312Packages.example-robot-data.doc
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.mim-solvers
- python312Packages.ndcurves
- python312Packages.ndcurves.doc
- python312Packages.neuralfoil
- python312Packages.neuralfoil.dist
- python312Packages.pinocchio
- python312Packages.pinocchio.doc
- python312Packages.piqp
- python312Packages.piqp.dist
- python312Packages.proxsuite
- python312Packages.proxsuite.doc
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pyvips
- python312Packages.pyvips.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.qpsolvers
- python312Packages.qpsolvers.dist
- python312Packages.scooby
- python312Packages.scooby.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.tsid
- python312Packages.tsid.doc
- python313Packages.aerosandbox
- python313Packages.aerosandbox.dist
- python313Packages.aligator
- python313Packages.aligator.doc
- python313Packages.casadi
- python313Packages.crocoddyl
- python313Packages.crocoddyl.doc
- python313Packages.example-robot-data
- python313Packages.example-robot-data.doc
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.mim-solvers
- python313Packages.ndcurves
- python313Packages.ndcurves.doc
- python313Packages.neuralfoil
- python313Packages.neuralfoil.dist
- python313Packages.pinocchio
- python313Packages.pinocchio.doc
- python313Packages.piqp
- python313Packages.piqp.dist
- python313Packages.proxsuite
- python313Packages.proxsuite.doc
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyvips
- python313Packages.pyvips.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.qpsolvers
- python313Packages.qpsolvers.dist
- python313Packages.scooby
- python313Packages.scooby.dist
- python313Packages.tsid
- python313Packages.tsid.doc
- qq
- rubyPackages.ruby-vips
- rubyPackages_3_4.ruby-vips
- rubyPackages_3_5.ruby-vips
- sharkey
- snapweb
- tsid
- tsid.doc
- ueberzugpp
- vips
- vips.bin
- vips.dev
- vips.devdoc
- vips.man
- vipsdisp
- walker
- waveterm
- ytfzf
- zipline

---

Error logs: `x86_64-linux`

pingvin-share.backend
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing npmBuildHook
warn The configuration property `package.json#prisma` is deprecated and will be removed in Prisma 7. Please migrate to a Prisma config file (e.g., `prisma.config.ts`).
For more information, see: https://pris.ly/prisma-config

prisma:warn Prisma failed to detect the libssl/openssl version to use, and may not work as expected. Defaulting to &quot;openssl-1.1.x&quot;.
Please manually install OpenSSL and try installing Prisma again.
Environment variables loaded from prisma/.env
prisma:warn Prisma failed to detect the libssl/openssl version to use, and may not work as expected. Defaulting to &quot;openssl-1.1.x&quot;.
Please manually install OpenSSL and try installing Prisma again.
Prisma schema loaded from prisma/schema.prisma
Error:
Cannot find module &#x27;/build/backend/node_modules/@prisma/client/runtime/query_engine_bg.sqlite.wasm-base64.js&#x27;
Require stack:
- /nix/store/x86s3hzbckr67yp64nqgfrl4wzhy0jk7-prisma-6.18.0/lib/prisma/packages/cli/build/index.js

</pre>
