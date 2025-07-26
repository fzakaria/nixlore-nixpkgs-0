From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbolyze: use pyproject = true, clean up
Date: Sat, 26 Jul 2025 02:05:12 +0000
Message-ID: <425835.c3120986803@nixpkgs.nixlore.dev>
In-Reply-To: <425835@nixpkgs.nixlore.dev>
References: <425835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425835#issuecomment-3120986803
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, running `which gerbolyze` and checking the wrapper, I don't see where `resvg` or `usvg` are added to the path. There must be an issue with the wrapper? 

Edit: Oh, uh, is it just missing a space?
