From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bob-nvim: init at 4.1.6
Date: Fri, 12 Dec 2025 18:44:17 +0000
Message-ID: <469880.r3573139694@nixpkgs.nixlore.dev>
In-Reply-To: <469880@nixpkgs.nixlore.dev>
References: <469880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469880#pullrequestreview-3573139694
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested it out as I was curious about the tool after it was requested already.
bob tries to write to `~/.bash-profile ` when you answer "yes" on whether to add to PATH, which failed because it is read-only here but nothing you can do. The rest seems to work fine.
I am a bit doubtful why would anyone need to use anything else than latest or nightly (which is quite easy with nix) but it seems popular and well made so fine by me.

Reviewed-by: teto <teto@users.noreply.github.com>
