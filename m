From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stevenblack: add `whitelistRegex` option
Date: Sat, 31 Jan 2026 15:30:38 +0000
Message-ID: <484658.c3828715454@nixpkgs.nixlore.dev>
In-Reply-To: <484658@nixpkgs.nixlore.dev>
References: <484658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484658#issuecomment-3828715454
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but it's still something I think is more suitable at a higher level, not down here.

I think the option should be specific to this module only, since the `/etc/hosts` dir is not just for blocklist only, but also mapping known hosts for other reasons. Thus, I do not think it makes sense to include this file at a higher level module.

Furthermore, if it was ultimately decided that this option should be in a higher level module, I imagine the option to be some kind of filter to find and replace the hosts files.In my opinion, that would be much less ergonomic to work with compared to the proposed option here.
