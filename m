From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.BerkeleyDB: db4 pin (26.05) breaks existing db-5.3 data on Linux, e.g. postgrey fails to start
Date: Sat, 21 Nov 2026 22:59:03 +0000
Message-ID: <577940.c7070561314@nixpkgs.nixlore.dev>
In-Reply-To: <577940@nixpkgs.nixlore.dev>
References: <577940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577940#issuecomment-7070561314
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’s indeed a slippery slope I absolutely don’t want us to get into.

What do you think of the use case of catching errors in upstream apps we don’t control?

Would you see a way to still have that option and not encouraging sloppiness in state version management?
