From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mautrix-signal: 26.10 -> 26.11, modernize; libsignal-ffi: 0.105.0 -> 0.106.1
Date: Tue, 17 Nov 2026 19:47:18 +0000
Message-ID: <589341.c6959044776@nixpkgs.nixlore.dev>
In-Reply-To: <589341@nixpkgs.nixlore.dev>
References: <589341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589341#issuecomment-6959044776
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @SchweGELBin! Got a build running now for mautrix-signal, then will push here.

It's also probably worth having a discussion about goolm. Starting 26.12, everything Mautrix will be using goolm as a default. I'm wondering how we should handle this - it's possible to force to use libolm still, and we could probably do that as a backport to 26.11, and start with goolm as the default on unstable to follow?

Although, that change _probably_ isn't very "breaking" so to say.
