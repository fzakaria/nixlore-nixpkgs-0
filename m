From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _010editor: 15.0.2 -> 16.0
Date: Sun, 17 Aug 2025 17:23:35 +0000
Message-ID: <433455.c3194531116@nixpkgs.nixlore.dev>
In-Reply-To: <433455@nixpkgs.nixlore.dev>
References: <433455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433455#issuecomment-3194531116
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @MyNameIsMajitelll for your contribution!

> I did notice that the platforms for this package are wrong, but this is best fixed in another PR that doesn't also include an update.

I don't think it was wrong per se. Previously, only the x86_64 installer was available, which can also run on aarch64 through [Rosetta](https://en.wikipedia.org/wiki/Rosetta_(software)). But you're right, I'll open a followup to fix this since a native installer for aarch64 is available, now.
