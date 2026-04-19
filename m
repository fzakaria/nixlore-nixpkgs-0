From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxigraph: 0.5.6 -> 0.5.7
Date: Sun, 19 Apr 2026 20:38:42 +0000
Message-ID: <511528.c4276769443@nixpkgs.nixlore.dev>
In-Reply-To: <511528@nixpkgs.nixlore.dev>
References: <511528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511528#issuecomment-4276769443
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my x86_64-linux box, I successfully imported a dataset and ran simple queries against it. The results are consistent with prior oxigraph versions.

Building and running also work on aarch64-linux. I haven't tried running nixpkgs-review on aarch64-linux, because it ooms my box.

Building on aarch64-darwin is broken (It fails some tests) since at least <https://hydra.nixos.org/build/319989481>. That was version 0.5.3. So this version bump is not worsening the situation.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511528`
Commit: `6b795109b6caee29632a41d4c2571b8339b031c2`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- oxigraph
