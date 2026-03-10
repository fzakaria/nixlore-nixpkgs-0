From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix-diff: 1.2.0 -> 1.4.1
Date: Tue, 10 Mar 2026 05:54:43 +0000
Message-ID: <498259.c4028889216@nixpkgs.nixlore.dev>
In-Reply-To: <498259@nixpkgs.nixlore.dev>
References: <498259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498259#issuecomment-4028889216
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think you tagged `v1.4.0` onto the wrong commit in `lix-diff`, and i'm guessing you did `nix-prefetch-github` to get the hash, but since the tag `v1.4.0` doesn't point to HEAD it didn't give you the right hash, so you can't actually build this.

(...i just spent so long trying to figure out what was happening, because `nix-prefetch-github` fetched the right things for the hash but then `nix-build`ing the src from this pr didn't work and complained about mismatched hashed *but only within nixpkgs-review*. thought this was a bug in lix for a minute ;-;)
