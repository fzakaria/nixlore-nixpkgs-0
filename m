From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unrar-wrapper: flag -v is not supported, and upstream is abandoned
Date: Tue, 05 May 2026 13:25:57 +0000
Message-ID: <516858.c4379680113@nixpkgs.nixlore.dev>
In-Reply-To: <516858@nixpkgs.nixlore.dev>
References: <516858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516858#issuecomment-4379680113
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @Artturin since you're the maintainer of `unrar-wrapper`.

> unrar-free (which is independent implementation [has some recent activity](https://gitlab.com/bgermann/unrar-free/-/commits/master?ref_type=HEADS))

That is the package that I maintain, not sure why I got pinged for this.

But anyway, my 2 cents: `unrar-free` is also not a drop-in replacement for `unrar` AFAIK, for example `unrar x` works but `unrar-free x` doesn't (it needs to be `unrar-free -x`).
