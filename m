From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aliases: cleanups and keep-sorted
Date: Sun, 26 Oct 2025 17:03:29 +0000
Message-ID: <455735.c3448698912@nixpkgs.nixlore.dev>
In-Reply-To: <455735@nixpkgs.nixlore.dev>
References: <455735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455735#issuecomment-3448698912
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does `block=yes` fix this? https://github.com/google/keep-sorted?tab=readme-ov-file#blocks

The problem is that `block=yes` works on balancing parens, quotes etc. - but has no idea of "double single quote" that we use for strings in nix. So for keep-sorted, the balancing ends with the opening quote for these strings - and then everything starts to break.
