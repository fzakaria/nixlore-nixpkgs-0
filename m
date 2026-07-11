From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] redmine: 6.1.3 -> 7.0.0
Date: Sat, 11 Jul 2026 14:27:42 +0000
Message-ID: <540152.c4946789567@nixpkgs.nixlore.dev>
In-Reply-To: <540152@nixpkgs.nixlore.dev>
References: <540152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540152#issuecomment-4946789567
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `redmine` is really conservative with its releases... seeing a `7.0.0` makes me think there _might_ be something worth reviewing in the release notes... is there anything we should mention, or all good?

I went through the release notes but I couldn't see any breaking changes. Just library updates, bug fixes and improvements. I've set up a local test instance and also rolled it out on a production instance. All good.

Edit: I'm still using Ruby 3.4. I didn't test it with Ruby 4.0. Will do.
