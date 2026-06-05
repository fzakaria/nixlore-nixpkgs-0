From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.fugit2-nvim: add gpgme as runtimeDeps
Date: Fri, 05 Jun 2026 20:31:38 +0000
Message-ID: <528513.c4635295330@nixpkgs.nixlore.dev>
In-Reply-To: <528513@nixpkgs.nixlore.dev>
References: <528513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528513#issuecomment-4635295330
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> note: Technically, this is an optional dependency. But I don't see any harm in adding it.

That's what I thought. gpgme doesn't really seem that big and I didn't find an example of someone putting an optional dependency in overrides.nix for a vimPlugin. It didn't seem the usual way to do it.
