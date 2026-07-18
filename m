From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy: use setuptools_80 at runtime
Date: Sat, 18 Jul 2026 06:54:25 +0000
Message-ID: <542501.c5010309644@nixpkgs.nixlore.dev>
In-Reply-To: <542501@nixpkgs.nixlore.dev>
References: <542501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542501#issuecomment-5010309644
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM. v4.0.0, which is out, removes the runtime dependency altogether. Is there a reason we're still on v3.x?

Aside from complexity, no, updating to v4 that wouldn't be a small fast fix. Think I can do this in separate PR, but I think that should not block this fix.
