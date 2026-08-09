From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocamlPackages.cohttp-async: fix build on darwin
Date: Sun, 09 Aug 2026 12:24:07 +0000
Message-ID: <550596.c5231504230@nixpkgs.nixlore.dev>
In-Reply-To: <550596@nixpkgs.nixlore.dev>
References: <550596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550596#issuecomment-5231504230
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550596`
Commit: `a6a29e9f93ec566208deef00679cfee98571bed6`

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- ocamlPackages.bonsai
- ocamlPackages_latest.bonsai

  :x: 1 package failed to build:

- tests.config-nix-unit

  :white_check_mark: 26 packages built:

- ocamlPackages.async_rpc_websocket
- ocamlPackages.cohttp-async
- ocamlPackages.cohttp-async_5_3
- ocamlPackages.cohttp-eio
- ocamlPackages.cohttp_async_websocket
- ocamlPackages.cohttp_static_handler
- ocamlPackages_latest.argon2
- ocamlPackages_latest.async_rpc_websocket
- ocamlPackages_latest.async_ssl
- ocamlPackages_latest.bytesrw
- ocamlPackages_latest.cohttp-async
- ocamlPackages_latest.cohttp-async_5_3
- ocamlPackages_latest.cohttp-eio
- ocamlPackages_latest.cohttp_async_websocket
- ocamlPackages_latest.cohttp_static_handler
- ocamlPackages_latest.conduit-async
- ocamlPackages_latest.ctypes-foreign
- ocamlPackages_latest.gdal
- ocamlPackages_latest.jsont
- ocamlPackages_latest.lilv
- ocamlPackages_latest.srt
- ocamlPackages_latest.tsdl
- ocamlPackages_latest.tsdl-image
- ocamlPackages_latest.tsdl-mixer
- ocamlPackages_latest.tsdl-ttf
- ocamlPackages_latest.xxhash

---

tests.config-nix-unit
<pre>          108|           args&#x27;

       … in the right operand of the update (//) operator
         at /nix/store/j1yg8l9wq2m7wgfaficvz0wg7pfigkjs-source/pkgs/stdenv/booter.nix:90:48:
           89|     # for the final stage.
           90|     { allowCustomOverrides = index == 1; } // (stageFun prevStage)
             |                                                ^
           91|   ) (lib.lists.reverseList stageFuns);

       … while evaluating the option `allowUnfree&#x27;:

       … while evaluating definitions from `nixpkgs.config&#x27;:

       (stack trace truncated; use &#x27;--show-trace&#x27; to show the full, detailed trace)

       error: infinite recursion encountered

😢 7/8 successful
error: Tests failed</pre>
