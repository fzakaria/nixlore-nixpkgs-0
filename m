From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-tui: init at 0.6.0
Date: Sat, 16 Aug 2025 11:42:23 +0000
Message-ID: <434081.c3193611132@nixpkgs.nixlore.dev>
In-Reply-To: <434081@nixpkgs.nixlore.dev>
References: <434081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434081#issuecomment-3193611132
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you mean by propagate? Do you mean `radicle-node` as a dependency of `radicle-tui`?

No, propagate it. If you install `radical-tui` you automatically get `radicale-node`, because running the former without the latter does not work.
