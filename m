From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: move libghostty-vt to a separate output instead of removing it
Date: Sat, 07 Nov 2026 01:33:10 +0000
Message-ID: <581938.c6700403383@nixpkgs.nixlore.dev>
In-Reply-To: <581938@nixpkgs.nixlore.dev>
References: <581938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581938#issuecomment-6700403383
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this change now that version 1.0 is released?
> 
> https://mitchellh.com/writing/libghostty-1-0

It might be better to add libghostty-vt as a completely separate package, based on the generated release tarballs, rather than trying to use a git tag.
