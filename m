From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.35.2 -> 5.4.1
Date: Fri, 11 Sep 2026 22:41:27 +0000
Message-ID: <539076.rc3993957293@nixpkgs.nixlore.dev>
In-Reply-To: <539076.rc3993834856@nixpkgs.nixlore.dev>
References: <539076@nixpkgs.nixlore.dev> <539076.rc3993834856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539076#discussion_r3993957293
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lego/package.nix b/pkgs/by-name/le/lego/package.nix

Infact, I would go so far as to say we don't care. If someone puts canonical and non canonical IPV6 addresses in their domains, that's on them. It's a lot of burden on us as maintainers for a very small minority of people, and something we can put in documentation until this patch is made upstream.
