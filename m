From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhai-lsp: init at 0-unstable-2022-10-25
Date: Mon, 18 Aug 2025 08:24:43 +0000
Message-ID: <434339.c3195645313@nixpkgs.nixlore.dev>
In-Reply-To: <434339@nixpkgs.nixlore.dev>
References: <434339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434339#issuecomment-3195645313
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream refuses to include a lockfile, so I would say we rather not include the package than committing thousand of lines to nixpkgs. What do you think?

Seems like that's the only choice.

> Wouldn't the lock file be regenerated upon build if it is not included?

I didn't see this one coming, tho, lol.  Don't know what to say tbh...  I guess people are just not into build systems and don't understand how they work?
