From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liv.trivial.version: don't make it available as lib.version
Date: Sat, 13 Jul 2019 12:45:46 +0000
Message-ID: <64693.c511119471@nixpkgs.nixlore.dev>
In-Reply-To: <64693@nixpkgs.nixlore.dev>
References: <64693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64693#issuecomment-511119471
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case you also want to drop the `builtins.trace` deprecation warning from `lib.nixpkgsVersion`.

So if I see this correctly, this is mostly a naming issue (a.k.a not everything from `lib` should be in the global "namespace"), not a direct problem with my change right? I have to admit that I don't remeber the exact reasons why I did the rename back then, but given the current issues, this seems fine to me :+1:
