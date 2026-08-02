From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-librespot: 0.9.0 -> 0.10.3
Date: Sun, 02 Aug 2026 21:32:30 +0000
Message-ID: <548552.r4839748662@nixpkgs.nixlore.dev>
In-Reply-To: <548552@nixpkgs.nixlore.dev>
References: <548552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548552#pullrequestreview-4839748662
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks overall fine, but `music-assistant` (`go-librespot`'s sole in-tree consumer) is pinned to `0.7.4`[^1].

Since this is the first bump, I'd rather wait for `music-assistant` to bump it first.

[^1]: https://github.com/music-assistant/server/blob/2.9.10/Dockerfile.base#L238
