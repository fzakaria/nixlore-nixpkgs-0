From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3-image: 3.4.8 -> 3.4.10
Date: Wed, 02 Dec 2026 18:32:23 +0000
Message-ID: <596694.r6156560590@nixpkgs.nixlore.dev>
In-Reply-To: <596694@nixpkgs.nixlore.dev>
References: <596694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596694#pullrequestreview-6156560590
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- contains fix for CVE-2026-117557
- bumps vendored zlib and libjxl (which we have unvendored)
- bumps vendored dav1d (which we aren't using)
- adds some more tests

upstream changes look fine

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
