From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.11] k3s: update all packages
Date: Fri, 09 Jan 2026 14:57:23 +0000
Message-ID: <477410.c3729251229@nixpkgs.nixlore.dev>
In-Reply-To: <477410@nixpkgs.nixlore.dev>
References: <477410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477410#issuecomment-3729251229
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we have two options:

1. Break `k3s_1_31`
2. Not backport updates for all other packages

I prefer option 1 and don't even feel bad about breaking an EOL package. Users that really need an up-to-date stable nixpkgs revision and `k3s_1_31` (I doubt there are many) can use an overlay to make it work.

Now maybe there is a third option, like keeping a legacy builder around for 1.31, but IMHO it's not worth the effort and I'd argue to make as little changes as possible to `release-25.11`, thus keeping it stable.
