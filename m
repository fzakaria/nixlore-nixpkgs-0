From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: 0.59.0 -> 0.60.0
Date: Tue, 20 Oct 2026 13:50:41 +0000
Message-ID: <576203.c6292439607@nixpkgs.nixlore.dev>
In-Reply-To: <576203@nixpkgs.nixlore.dev>
References: <576203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576203#issuecomment-6292439607
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with disabling tests, we have seen quite a bit of flackiness, so automated updates by the bot essentially never work.
On top of that checks are less useful for rust, there is no possibility of a runtime error because of an import.

What we loose is that if this ever depends on dynamic linking, then we would never know this is broken.
