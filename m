From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.11] zellij: 0.43.1 -> 0.44.1
Date: Sat, 25 Apr 2026 07:14:41 +0000
Message-ID: <513117.c4318433750@nixpkgs.nixlore.dev>
In-Reply-To: <513117@nixpkgs.nixlore.dev>
References: <513117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513117#issuecomment-4318433750
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... I just had a look at the commit messages and they are picked from commits that are not in nixpkgs.
I am wary about whether this is the way.

FWIW, I rewrote the commits here: https://github.com/matthiasbeyer/nixpkgs/tree/backport/fix/zellij

You can `reset --hard` to that state if you want, or edit the commit messages and update this PR, but I am not sure about merging with these commit messages, sorry.

Hope we can resolve this quickly as zellij  is broken for too long already :laughing:
