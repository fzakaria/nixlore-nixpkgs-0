From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos-container: set pname and version"
Date: Thu, 20 Aug 2026 21:10:38 +0000
Message-ID: <547649.c5361706695@nixpkgs.nixlore.dev>
In-Reply-To: <547649@nixpkgs.nixlore.dev>
References: <547649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547649#issuecomment-5361706695
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I fail to see a meaningful way of adding version here. Or at least not in a simple way. Anyway, let's get into a working state fast – and perhaps retry later.

I wonder if having `replaceVarsWith` use `name=pname` instead of rewriting name to `${pname}-${version}` like I implemented in https://github.com/NixOS/nixpkgs/pull/545009 would be a good idea.

Probably not?
