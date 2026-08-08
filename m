From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocamlPackages.cohttp-async: fix build on darwin
Date: Sat, 08 Aug 2026 20:51:38 +0000
Message-ID: <550596.c5228095979@nixpkgs.nixlore.dev>
In-Reply-To: <550596@nixpkgs.nixlore.dev>
References: <550596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550596#issuecomment-5228095979
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550596`
Commit: [`ee0745b906dba1073d8c93596514829aac3ba595`](https://github.com/NixOS/nixpkgs/commit/ee0745b906dba1073d8c93596514829aac3ba595) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee0745b906dba1073d8c93596514829aac3ba595..pull/550596/head))
Merge: [`2efb90d37149486c0273f5267fd2214e259fbc4c`](https://github.com/NixOS/nixpkgs/commit/2efb90d37149486c0273f5267fd2214e259fbc4c)

Triggered by @stepbrobd (81826728)
Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/31277544009/attempts/1

---
### `x86_64-linux`
:white_check_mark: 1 package built:

- tests.config-nix-unit

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 6 packages failed to build:

- ocamlPackages.cohttp-eio
- ocamlPackages_latest.async_rpc_websocket (ocamlPackages_latest.janeStreet.async_rpc_websocket)
- ocamlPackages_latest.cohttp-async
- ocamlPackages_latest.cohttp-async_5_3
- ocamlPackages_latest.cohttp_async_websocket (ocamlPackages_latest.janeStreet.cohttp_async_websocket)
- ocamlPackages_latest.cohttp_static_handler (ocamlPackages_latest.janeStreet.cohttp_static_handler)
:white_check_mark: 7 packages built:

- ocamlPackages.async_rpc_websocket (ocamlPackages.janeStreet.async_rpc_websocket)
- ocamlPackages.cohttp-async
- ocamlPackages.cohttp-async_5_3
- ocamlPackages.cohttp_async_websocket (ocamlPackages.janeStreet.cohttp_async_websocket)
- ocamlPackages.cohttp_static_handler (ocamlPackages.janeStreet.cohttp_static_handler)
- ocamlPackages_latest.cohttp-eio
- tests.config-nix-unit
