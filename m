From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxigraph: add rdf-12 feature
Date: Thu, 08 Jan 2026 17:26:43 +0000
Message-ID: <478130.r3640463784@nixpkgs.nixlore.dev>
In-Reply-To: <478130@nixpkgs.nixlore.dev>
References: <478130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478130#pullrequestreview-3640463784
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The `rdf-12` feature was introduced in v0.5.0.

Diff looks good.

The tool still works. (I successfully imported a dataset and ran some basic queries.)

I haven't tried to do any RDF 1.2 specific things, just did what I've done before and observed that it still behaves the same.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478130`
Commit: `52e49ca59d20e571b1d97762a7b2f3c6f423d06b`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- oxigraph

### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- oxigraph

Reviewed-by: tnias <tnias@users.noreply.github.com>
