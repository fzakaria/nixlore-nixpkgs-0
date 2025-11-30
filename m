From: "42LoCo42" <42LoCo42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pspy: init at 1.2.1
Date: Sun, 30 Nov 2025 08:54:10 +0000
Message-ID: <465624.c3592364331@nixpkgs.nixlore.dev>
In-Reply-To: <465624@nixpkgs.nixlore.dev>
References: <465624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465624#issuecomment-3592364331
X-GitHub-Login: 42LoCo42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't do that. That's what `pkgsStatic` is for.

This tries to build Go itself statically, which I certainly can't test on my machine.
In contrast, `CGO_ENABLED = 0` works perfectly fine and is used by many packages.
