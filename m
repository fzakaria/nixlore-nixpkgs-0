From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-patchelf & patchelf: add options to generate relative RPATHs ($ORIGIN)
Date: Mon, 22 Jun 2026 18:39:22 +0000
Message-ID: <534339.c4771668841@nixpkgs.nixlore.dev>
In-Reply-To: <534339@nixpkgs.nixlore.dev>
References: <534339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534339#issuecomment-4771668841
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not enabled **yet** in this PR but I would like to enable it in subsequent PRs or maybe enable it via a `stdenv` flag for derivations with a new `meta` attribute like `relocatable = true;`.

The only downside that I can think to using `$ORIGIN` here is that if a derivation copies a binary from one output to another it _may_ break **however** that is a big anti-pattern as it wastes cache among other things.
