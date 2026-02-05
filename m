From: "eduhoribe" <eduhoribe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: remove
Date: Thu, 05 Feb 2026 17:44:44 +0000
Message-ID: <487308.c3855183457@nixpkgs.nixlore.dev>
In-Reply-To: <487308@nixpkgs.nixlore.dev>
References: <487308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487308#issuecomment-3855183457
X-GitHub-Login: eduhoribe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't know that it was possible to mark a package as broken, sorry.

Did a quick search on it and, just be sure, are you talking about the [`meta.broken`](https://github.com/NixOS/nixpkgs/blob/096ea1d691463b8d5a20e6b27ea31297930a913d/doc/stdenv/meta.chapter.md#broken-var-meta-broken) attribute?

Seems like an interesting way to go, since `lunarvim` does work partially (for now at least).
