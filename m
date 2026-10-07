From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chafa: 1.18.2 -> 1.18.3
Date: Wed, 07 Oct 2026 10:31:24 +0000
Message-ID: <566294.r5441006242@nixpkgs.nixlore.dev>
In-Reply-To: <566294@nixpkgs.nixlore.dev>
References: <566294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566294#pullrequestreview-5441006242
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux (NixOS unstable), applied on top of current master.

- Builds fine, all outputs (`bin`, `dev`, `man`, `out`) are produced and `chafa --version` reports 1.18.3.
- Rendered PNG, JPEG, GIF, WebP and a PNG with alpha in symbols, 256-colour, monochrome, braille, sixel, kitty and iterm modes, side by side with 1.18.2: no failures. Output is byte-identical except for sixels and coloured braille/dithered output, which fits the palette and background fixes in the release notes.
- `fastfetch` still builds against the new library.

Disclosure: the tests were scripted and run with Claude Code (claude-opus-5-5), which also drafted this comment; I reviewed the results.

Reviewed-by: jontxux <jontxux@users.noreply.github.com>
