From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzip: Do not do extension-based unpack detection
Date: Mon, 19 Oct 2026 11:31:27 +0000
Message-ID: <574492.r5570884246@nixpkgs.nixlore.dev>
In-Reply-To: <574492@nixpkgs.nixlore.dev>
References: <574492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574492#pullrequestreview-5570884246
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also in https://github.com/NixOS/nixpkgs/blob/dc49b8f101799bdea8731f1ef85b35c8d5c5c7a8/pkgs/stdenv/generic/setup.sh#L1278 `_defaultUnpack` already tried to unpack the file.

So this hook did not do anything before.

I am just wondering, what made you make this change?
