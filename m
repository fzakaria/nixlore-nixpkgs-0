From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] formats.kdl: init (usage ergonomics)
Date: Tue, 22 Jul 2025 23:48:06 +0000
Message-ID: <426828.c3105154297@nixpkgs.nixlore.dev>
In-Reply-To: <426828@nixpkgs.nixlore.dev>
References: <426828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426828#issuecomment-3105154297
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems at least i and @nezia1 are in agreement that this probably needs a different namespace. But uh. Which namespace? I genuinely don't know.

As I said, I'd be completely fine with something like `pkgs.kdl`. I think introducing a new namespace here would make sense, and would allow for adding new functions to it! It just sucks that KDL is in such a weird spot, between fully mergeable and a `pkgs.writers` programming language, but I think this is probably our best course of action.

Or perhaps we could go with `pkgs.fromKDL`? I don't mind either, but we'd have to get more opinions from people more experienced with the underlying namespaces under `pkgs`/`lib`.
