From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve: fix finalAttrs compatibility
Date: Sun, 04 Oct 2026 13:55:54 +0000
Message-ID: <519440.c5980757856@nixpkgs.nixlore.dev>
In-Reply-To: <519440@nixpkgs.nixlore.dev>
References: <519440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519440#issuecomment-5980757856
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt @ShamrockLee It looks like an example's been added to the docs since we did this, and the most obvious thing I see is that the inner mkDerivation is using finalAttrs:

https://github.com/NixOS/nixpkgs/blob/2872e79c7b40eeab21503ae19437a8581d90df84/doc/build-helpers/fixed-point-arguments.chapter.md?plain=1#L131-L143

May be a little bit before I can get to it. I'm deep into some unrelated tedious debugging and don't want to risk setting it down in case it's hard to pick back up.
