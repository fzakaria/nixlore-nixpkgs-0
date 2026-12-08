From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: allow broader libLLVM names in bootstrap tools
Date: Tue, 08 Dec 2026 15:15:39 +0000
Message-ID: <597670.r6243501058@nixpkgs.nixlore.dev>
In-Reply-To: <597670@nixpkgs.nixlore.dev>
References: <597670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597670#pullrequestreview-6243501058
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This change looks fine. I tested building with LLVM 21, and the tests pass. I assume it also works once LLVM 23 is the default.

Reviewed-by: reckenrode <reckenrode@users.noreply.github.com>
