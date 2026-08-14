From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dirsearch: 0.4.3 -> 0.5.0, add top level alias (with toPythonApplication)
Date: Fri, 14 Aug 2026 16:08:32 +0000
Message-ID: <552696.c5295509556@nixpkgs.nixlore.dev>
In-Reply-To: <552696@nixpkgs.nixlore.dev>
References: <552696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552696#issuecomment-5295509556
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/darwin-maintainers can someone check whether dirsearch works on macos at all?

depending on the answer I'd either do `meta.platforms = linux` or `doCheck = isLinux`

or alternatively find out why the tests fail on macos (something permission error for `self.socket.bind(...)`) and fix them
