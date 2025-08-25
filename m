From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate lib.inNixShell
Date: Mon, 25 Aug 2025 16:29:40 +0000
Message-ID: <436814.c3220937176@nixpkgs.nixlore.dev>
In-Reply-To: <436814@nixpkgs.nixlore.dev>
References: <436814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436814#issuecomment-3220937176
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we add a warning in `lib` for `inNixShell`? Would this violate the eval cleanliness check?

That should only be a problem, if `inNixShell` was still used in nixpkgs. If it's not, a warning should be good.
