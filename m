From: "szympajka" <szympajka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neoditronix: init at 1.0.2
Date: Tue, 24 Mar 2026 09:24:42 +0000
Message-ID: <470077.c4116649721@nixpkgs.nixlore.dev>
In-Reply-To: <470077@nixpkgs.nixlore.dev>
References: <470077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470077#issuecomment-4116649721
X-GitHub-Login: szympajka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470077`
Commit: `727c67d66fc5856bb3fa653c70c55f93d4d44e1e`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- neoditronix

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Failure details:
```
error: Cannot build '/nix/store/13zsykjs1bq72amsffwh7mg6kql0vh3d-neoditronix-win.zip.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/npg5r830rq3jnpjrg2jgr69a7ygng7k6-neoditronix-win.zip
       Last 2 log lines:
       > structuredAttrs is enabled
       > Error: Either set the environment variable NIX_ITCHIO_API_KEY (for the nix-daemon in multi user mode) or manually download neoditronix-win.zip from https://ohm002log.itch.io/neoditronix and add it to the nix store.
       For full logs, run:
         nix log /nix/store/13zsykjs1bq72amsffwh7mg6kql0vh3d-neoditronix-win.zip.drv
error: Cannot build '/nix/store/42fg7p9j5lzk1hmlcnqads985sqj3r08-neoditronix-1.0.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qz6g1hf3az4lrrv800kp9vxkw05h30fr-neoditronix-1.0.2
error: Cannot build '/nix/store/zr9ky2r5px6fik3rdp6gr9bs7bnnwqp8-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/w78gxa2anqnmipy1wkwnx339z2qjmmp9-review-shell
```
I never used itchio. Is that failure totally expected?
