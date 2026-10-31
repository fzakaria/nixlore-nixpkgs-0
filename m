From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {,nixos/}postfix: remove setgid from sendmail wrapper, remove mailq wrapper
Date: Sat, 31 Oct 2026 20:11:14 +0000
Message-ID: <570671.c6548552830@nixpkgs.nixlore.dev>
In-Reply-To: <570671@nixpkgs.nixlore.dev>
References: <570671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570671#issuecomment-6548552830
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very much understandable. There is movement upstream to get rid of the sgid requirement altogether using a new `postdmux` helper service in [this thread](https://www.mail-archive.com/postfix-users@postfix.org/msg108314.html), which is why I have mostly let this sit after I got it working. Hopefully we can get rid of all security wrappers for postfix soon-ish.
