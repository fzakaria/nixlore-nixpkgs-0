From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add missing meta.homepage with source git repository
Date: Sun, 26 Apr 2026 20:51:30 +0000
Message-ID: <512901.c4322975221@nixpkgs.nixlore.dev>
In-Reply-To: <512901@nixpkgs.nixlore.dev>
References: <512901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512901#issuecomment-4322975221
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure what to do with the `meta.homepage = ...` cases

I get where this is coming from, but should we drop adding the `meta.homepage` for those packages? I am not sure about it. Indeed, not having a License set is clearly an issue, but not having a homepage set is also an issue... You clearly have more experience dealing with the nixpkgs', so your call on this.
