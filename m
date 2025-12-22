From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libheif: fix build for structuredAttrs
Date: Mon, 22 Dec 2025 17:15:11 +0000
Message-ID: <472537.c3682984293@nixpkgs.nixlore.dev>
In-Reply-To: <472537@nixpkgs.nixlore.dev>
References: <472537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472537#issuecomment-3682984293
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No need to enable __structuredAttr here? Or did I miss a discussion about that?

Having env vars inside `env` is the way to go in general: it is nice-to-have for `__structuredAttrs = false` but required for `__structuredAttrs = true`, so we can just make this forward-compatible change without forcing a rebuild right now.
