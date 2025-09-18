From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: parse configfile at eval-time if possible
Date: Thu, 18 Sep 2025 14:51:16 +0000
Message-ID: <434608.c3307929489@nixpkgs.nixlore.dev>
In-Reply-To: <434608@nixpkgs.nixlore.dev>
References: <434608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434608#issuecomment-3307929489
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to unescape escape sequences in strings. See #302802 where I tried to use `fromJSON`, which is ... not ideal, but should be close enough. Theoretically `.config` files are written in GNU Makefile language, so we could make a custom function for that.

A more minor point is that the docs need updating to reflect this, I think. Again see #302802

What do you think?
