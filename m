From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: fix linux build by skipping network test
Date: Mon, 08 Jun 2026 14:54:34 +0000
Message-ID: <529551.c4650262491@nixpkgs.nixlore.dev>
In-Reply-To: <529551@nixpkgs.nixlore.dev>
References: <529551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529551#issuecomment-4650262491
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Couldn't we make this conditional based on isLinux?

We could, but it's making an actual network request so I don't see the need to allow that on darwin just because bad/no sandbox.
