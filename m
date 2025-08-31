From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-25.05] treewide: pytestFlagsArray -> enabledTestPaths (trivial)
Date: Sun, 31 Aug 2025 19:34:05 +0000
Message-ID: <438727.c3240363161@nixpkgs.nixlore.dev>
In-Reply-To: <438727@nixpkgs.nixlore.dev>
References: <438727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438727#issuecomment-3240363161
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd support a backport (assuming that this is indeed non-breaking) for the reason you say: in my experience, backporting treewides significantly improves the odds that an automatic backport will succeed. And it's harder to backport the changes from a treewide only as to one file.

Same vibe. We backported several fixed-point-attributes support (e.g., `buildGoModule (finalAttrs: { })`) for the same reason.
