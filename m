From: "posch" <posch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nfs-client: add dns_resolver entry to request-key.conf
Date: Wed, 29 Oct 2025 05:51:33 +0000
Message-ID: <455207.c3459956415@nixpkgs.nixlore.dev>
In-Reply-To: <455207@nixpkgs.nixlore.dev>
References: <455207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455207#issuecomment-3459956415
X-GitHub-Login: posch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One final consideration. The current file is created using environment.etc."request-key.conf". Thus, one could use environment.etc."request-key.conf".enable = false to disable the default config. Maybe there's also a way to override it's content. In any case, we already have full configurability. You can extend the config with additional files in request-key.d, and disable the default config with enable = false.

What's missing is documentation, but there is currently no option where we could put it. The wiki might be a good place for now.

So I'd be happy with adding the dns_resolver to the current default /etc/request-key.conf, and put some documentation into the wiki.

(I'll be away from github for the next days)
