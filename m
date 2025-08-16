From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-tui: init at 0.6.0
Date: Sat, 16 Aug 2025 11:37:44 +0000
Message-ID: <434081.c3193608340@nixpkgs.nixlore.dev>
In-Reply-To: <434081@nixpkgs.nixlore.dev>
References: <434081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434081#issuecomment-3193608340
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should propagate `radicle-node` here, as `radicle-tui`/`rad-tui` is a replacement for the `rad` command, which forwards calls to `rad`... so there's no point in having `rad-tui` without `rad`, is there?

What do you mean by propagate?  Do you mean `radicle-node` as a dependency of `radicle-tui`?
