From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pspy: init at 1.2.1
Date: Sun, 30 Nov 2025 08:00:29 +0000
Message-ID: <465624.c3592333457@nixpkgs.nixlore.dev>
In-Reply-To: <465624@nixpkgs.nixlore.dev>
References: <465624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465624#issuecomment-3592333457
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since it's supposed to be copied to any target machine, I'm building a static binary here.

Don't do that. That's what `pkgsStatic` is for.
