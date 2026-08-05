From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: add `doc` & `man` outputs
Date: Wed, 05 Aug 2026 23:54:39 +0000
Message-ID: <530122.c5198745819@nixpkgs.nixlore.dev>
In-Reply-To: <530122@nixpkgs.nixlore.dev>
References: <530122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530122#issuecomment-5198745819
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix will complain if the man output is empty so the check is probably redundant.

Personally, I would not put `man3` into `man` output as it is big and probably not used by 99% of users (IIRC, it contains mainly API docs for developers). Maybe we could move it to `devdoc` or `devman` output.
