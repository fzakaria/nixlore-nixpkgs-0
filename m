From: "alex-robbins" <alex-robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shikane: Fix man page output path
Date: Fri, 28 Nov 2025 22:28:04 +0000
Message-ID: <464529.c3590638211@nixpkgs.nixlore.dev>
In-Reply-To: <464529@nixpkgs.nixlore.dev>
References: <464529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464529#issuecomment-3590638211
X-GitHub-Login: alex-robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually this isn't quite right: the man page for `shikanectl` is still not available.

I guess it isn't matched by the `./build/man/shikane.*` pattern that this commit uses. If there are no other files in that directory, I suppose that `./build/man/*` would be better.
