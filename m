From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gixy: 0.1.21 -> 0.13.0; RFC: switch to maintained fork
Date: Tue, 19 May 2026 22:34:56 +0000
Message-ID: <471466.c4492642210@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466#issuecomment-4492642210
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think catching issues and handling them gracefully instead of throwing a trace would be appreciated by our users.

It's fine if gixy says … this config is likely invalid, don't expect it to work.

It could also signal that via a specific exit code, that we can handle as we need to.

And if we have examples where that doesn't hold we'd send them upstream.

That being said, we have to look long and hard how migrating affects the UX and our existing integration tests. That's something for after we've made our 26.05 release in two weeks or so.
