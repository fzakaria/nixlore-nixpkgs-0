From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-full: fix cross build with wayland support
Date: Sun, 04 Jan 2026 05:24:41 +0000
Message-ID: <475967.c3707712332@nixpkgs.nixlore.dev>
In-Reply-To: <475967@nixpkgs.nixlore.dev>
References: <475967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475967#issuecomment-3707712332
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI -- not a blocker -- the cross build is still missing ruby (we build ruby and pass `--enable-rubyinterp`; vim just can't find it probably because it's not on PATH).:
```
checking --enable-rubyinterp argument... yes
checking --with-ruby-command argument... defaulting to ruby
checking for ruby... no
```
