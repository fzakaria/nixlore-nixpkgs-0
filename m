From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stremio-linux-shell: 1.0.2 -> 1.1.2; install more files
Date: Mon, 13 Jul 2026 23:08:43 +0000
Message-ID: <538322.c4963676350@nixpkgs.nixlore.dev>
In-Reply-To: <538322@nixpkgs.nixlore.dev>
References: <538322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538322#issuecomment-4963676350
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> w.r.t. wrappers: you don't really need to wrap the whole derivation if all you need is a launcher that disables the window decorations. Instead consider adding a `makeDesktopItem` derivation to your `environment.systemPackages` with the correct arguments

That would only work when starting the application via the desktop item though, wouldn't it? But I guess that might not be a problem depending on your use case.

> whats the status on this PR btw? It LGTM, but is it ready to merge?

Ready to merge from my POV. Thanks for taking a look at this!
