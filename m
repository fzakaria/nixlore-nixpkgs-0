From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flang: init at 20.x
Date: Wed, 30 Jul 2025 09:59:51 +0000
Message-ID: <428306.c3135631492@nixpkgs.nixlore.dev>
In-Reply-To: <428306@nixpkgs.nixlore.dev>
References: <428306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428306#issuecomment-3135631492
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it supposed to be unusable with libstdc++, or is this a bug that should be reported/fixed?

Looks like this was caused by a compatibility issue between LLVM and GCC. Since Flang is a subproject of LLVM, it's reasonable to assume it's primarily intended to be built with Clang and libc++.

While this isn't necessarily a bug in the strict sense, it does represent a portability issue. It might be worth reporting upstream to help improve support for GCC-based builds.
