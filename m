From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: Fix support for multiple flags in CFLAGS_EXTRAS
Date: Thu, 11 Sep 2025 13:06:26 +0000
Message-ID: <441438.c3280564708@nixpkgs.nixlore.dev>
In-Reply-To: <441438@nixpkgs.nixlore.dev>
References: <441438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441438#issuecomment-3280564708
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you be able to try keeping `makeFlags` and enabling `__structuredAttrs` instead to see if that works?
