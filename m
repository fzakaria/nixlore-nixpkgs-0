From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-webui: fix build
Date: Tue, 02 Sep 2025 16:08:54 +0000
Message-ID: <438551.c3245964905@nixpkgs.nixlore.dev>
In-Reply-To: <438551@nixpkgs.nixlore.dev>
References: <438551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438551#issuecomment-3245964905
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please do that. Versioned attributes are not allowed in python-packages.nix.
In fact, I suggest we add a new package python3Packages.rapidocr and revert https://github.com/NixOS/nixpkgs/commit/ea9aaaf8d322b05a12fe3339d403fde6a4020476 and maybe https://github.com/NixOS/nixpkgs/commit/f36ece2a4790ef1862708d33aa32c88f77e9bd30.
Make sure to add passthru.skipBulkUpdate and # nixpkgs-update: no auto update so rapidocr-onnxruntime isn't updated again in the future.

Done.

@pluiedev @dotlambda
