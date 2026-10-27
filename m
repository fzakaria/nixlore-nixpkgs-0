From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ghostty{,-bin}: 1.3.1 -> 1.4.0
Date: Tue, 27 Oct 2026 17:13:56 +0000
Message-ID: <579717.c6448515136@nixpkgs.nixlore.dev>
In-Reply-To: <579717@nixpkgs.nixlore.dev>
References: <579717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579717#issuecomment-6448515136
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to add `-Dinstalled-exe-path` to the build flags.
Wouldn't hurt to add the install checks for the various service files that were added recently.
I'd stay stick with `zon2nix` for now as that's what's been tested with upstream. We can experiment with the "native" fetcher for 1.5 or with a later update to the 1.4 package.
