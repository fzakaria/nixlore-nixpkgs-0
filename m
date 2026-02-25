From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-id: 2.2.0 -> 2.3.0
Date: Wed, 25 Feb 2026 17:22:40 +0000
Message-ID: <494082.c3960778427@nixpkgs.nixlore.dev>
In-Reply-To: <494082@nixpkgs.nixlore.dev>
References: <494082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494082#issuecomment-3960778427
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed a possible fix for the Darwin test failure. If it doesn't work, it should be sufficient to simply skip `TestIsURLPrivate` on Darwin.
