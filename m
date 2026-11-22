From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dawarich: 1.21.0 -> 1.23.0
Date: Sun, 22 Nov 2026 20:47:14 +0000
Message-ID: <590694.r6014452202@nixpkgs.nixlore.dev>
In-Reply-To: <590694@nixpkgs.nixlore.dev>
References: <590694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590694#pullrequestreview-6014452202
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built and tested including NixOS test on x86_64-linux.
Reviewed the archive encryption key file logic superficially, it looks correct. I'm not a big fan of keeping secrets in `dataDir` but IIRC that was a Rails/Dawarich limitation so it's fine I guess.

Reviewed-by: hesiod <hesiod@users.noreply.github.com>
