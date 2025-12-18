From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/setup-hooks/multiple-outputs.sh: export varNames
Date: Thu, 18 Dec 2025 01:05:26 +0000
Message-ID: <471627.c3667854232@nixpkgs.nixlore.dev>
In-Reply-To: <471627@nixpkgs.nixlore.dev>
References: <471627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471627#issuecomment-3667854232
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does seem that this patch needs to work for derivations that consume gobject-introspection, not any particular one.
It already has a setup hook, so perhaps the hook could define and export something like `NIX_GOBJECT_INTROSPECTION_FALLBACK_PATH`.
That way we have a greppable paper trail and a bit more control when the need arises.

Don't confuse me for a gobject expert though. I don't really know any of its history.
