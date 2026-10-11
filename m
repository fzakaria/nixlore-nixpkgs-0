From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agda: make infrastructure aware of Mikan
Date: Sun, 11 Oct 2026 12:31:21 +0000
Message-ID: <572074.c6109045337@nixpkgs.nixlore.dev>
In-Reply-To: <572074@nixpkgs.nixlore.dev>
References: <572074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572074#issuecomment-6109045337
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It occurred to me that we can set a default value for `AGDA_DIR` in the wrapper containing `libraries` and `defaults` files, instead of relying on `--library-file` and `--defaults-file` (the latter only being supported by Mikan), so I've gone ahead and done that. This has the added benefit that the user can override the libraries/defaults file further at runtime.
