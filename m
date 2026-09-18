From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openthread-border-router: 2026.06.0 -> 2026.09.0
Date: Fri, 18 Sep 2026 20:55:05 +0000
Message-ID: <564662.r5252521495@nixpkgs.nixlore.dev>
In-Reply-To: <564662@nixpkgs.nixlore.dev>
References: <564662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564662#pullrequestreview-5252521495
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd separate out the version bump from the firewall switch. [The legacy backend is still upstream's default][1].

[1]: https://github.com/openthread/ot-br-posix/blob/fd872ab9d4afdfaf034b3b1154fed08b8b6d1e43/etc/cmake/options.cmake#L89-L103
