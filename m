From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] command-not-found: init package
Date: Mon, 19 Oct 2026 21:58:44 +0000
Message-ID: <574536.c6278305728@nixpkgs.nixlore.dev>
In-Reply-To: <574536@nixpkgs.nixlore.dev>
References: <574536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574536#issuecomment-6278305728
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much for the detailed review!

Considering that I created another PR, I think I can:
- merge the `command-not-found` nixos test first, rebase, add `nixosTests.command-not-found` to `passthru`, and then merge this.
- merge this first, rebase the other one and add `nixosTests.command-not-found` to `passthru` over there.
- just discard this and put everything in the `nixosTests.command-not-found`. This is a draft anyway.

Which one sounds better?
