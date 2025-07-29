From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: drop weird LFS64 hacks
Date: Tue, 29 Jul 2025 07:53:04 +0000
Message-ID: <427411.c3131137998@nixpkgs.nixlore.dev>
In-Reply-To: <427411@nixpkgs.nixlore.dev>
References: <427411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427411#issuecomment-3131137998
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like sqliteInt.h defines `_FILE_OFFSET_BITS=64` anyway, as long as a build flag that we're not setting isn't set, so this shouldn't even be a functional change on 32-bit.
