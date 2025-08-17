From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: use sha256 instead of sha256_generic
Date: Sun, 17 Aug 2025 10:59:15 +0000
Message-ID: <434430.c3194307747@nixpkgs.nixlore.dev>
In-Reply-To: <434430@nixpkgs.nixlore.dev>
References: <434430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434430#issuecomment-3194307747
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A summary, as discussed in chat:

- `>= 2.6.24 && < 6.15`: The `sha256-generic` module has an alias `sha256`: https://github.com/torvalds/linux/commit/ad5d27899fdbe7a66e57fdf1af883dbd7ff88dac#diff-c4f4015c0d281b055f95d1227010b3d2051ad384423b867531749b0969824740R342
- `>= 6.15 && < 6.17`: The `sha256` module has an alias `sha256-generic`: https://github.com/torvalds/linux/commit/950e5c84118c9e5b06bb9a9b64edf989ee4034df#diff-539b976a8831d05c62d9eef4e3246fbc79acfb62e4ae124bb32d8d899ee6a2e6R239
- `>= 6.17`: The `sha256` module no longer has an alias `sha256-generic`: https://github.com/torvalds/linux/commit/e0cd3716910385ba1ccbd433c860516cf806fc71#diff-539b976a8831d05c62d9eef4e3246fbc79acfb62e4ae124bb32d8d899ee6a2e6L279
