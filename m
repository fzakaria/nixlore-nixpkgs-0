From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fzf: don't source automatically
Date: Fri, 29 Aug 2025 13:54:17 +0000
Message-ID: <433661.r3168824930@nixpkgs.nixlore.dev>
In-Reply-To: <433661@nixpkgs.nixlore.dev>
References: <433661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433661#pullrequestreview-3168824930
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might make sense to also add this to `programs.fzf` we have in nixpkgs?

Otherwise seems reasonable to me.

cc @SuperSandro2000 who added this earlier. I think doing the `fzf --fish` part in a module is also fine. Especially since the behavior is inconsistent between bash/zsh and fish.
