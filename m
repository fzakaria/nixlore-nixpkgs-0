From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: assert that `env` is an attrset
Date: Thu, 17 Jul 2025 22:12:31 +0000
Message-ID: <426211.c3085676392@nixpkgs.nixlore.dev>
In-Reply-To: <426211@nixpkgs.nixlore.dev>
References: <426211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426211#issuecomment-3085676392
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do think that making env throw when not an attrset makes sense, but didn't think that I had enough knowledge to make that decision, so opened this PR instead.

I think I'm gutsy enough to merge that PR now.

> There was a bug in one of llama.cpp's nix files

Yeah -- I think either I or @SomeoneSerge wrote that bug 😳 Thanks for the real-life example. I do have commit rights over there and I have let the derivation rot somewhat so please tag me on the PR to fix.
