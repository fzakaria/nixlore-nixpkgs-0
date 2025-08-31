From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nebula: enable reloadable configuration
Date: Sun, 31 Aug 2025 22:51:03 +0000
Message-ID: <428961.r3171825082@nixpkgs.nixlore.dev>
In-Reply-To: <428961@nixpkgs.nixlore.dev>
References: <428961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428961#pullrequestreview-3171825082
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why the move of the blocks?

AFAICT you've moved the systemd service definition, at least according to the GH diff?

Technically it doesn't matter of course, but it sure doesn't help when trying to read the diff, or when someone in the future wanna read `git blame` to figure out _why_ something was written in a certain way.
