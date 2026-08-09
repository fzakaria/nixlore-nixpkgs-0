From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: do not force allowUnfree for every package
Date: Sun, 09 Aug 2026 19:44:26 +0000
Message-ID: <550880.c5233513025@nixpkgs.nixlore.dev>
In-Reply-To: <550880@nixpkgs.nixlore.dev>
References: <550880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550880#issuecomment-5233513025
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You (or should I say, Claude) don't understand the optimization. This essentially undoes the real point of that commit, which was to ensure that people who set `allowUnfree` don't have to evaluate whether every package is unfree.

Granted, it does seem impossible to avoid here, but I'll take a look. Also, please don't use Claude in replies to people, as I see you've been doing in the other reply - it's against our AI policy.
