From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl{,Minimal}: patch shebang of wcurl script with host runtimeShell
Date: Mon, 23 Feb 2026 21:45:34 +0000
Message-ID: <493004.c3947500430@nixpkgs.nixlore.dev>
In-Reply-To: <493004@nixpkgs.nixlore.dev>
References: <493004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493004#issuecomment-3947500430
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately `optionalString` wouldn't work here, `postFixup = ""` is different than no `postFixup`.  You could make it conditional by putting it in `env` with an `optionalAttrs` or by setting it to `null` when when it is not needed.

I don't see either that much in the nixpkgs codebase, I might be missing something.
