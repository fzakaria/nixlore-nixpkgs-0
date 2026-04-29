From: "psentee" <psentee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.formats.toml: strings are generated in single quotes, which isn't recognized by some programs
Date: Wed, 29 Apr 2026 15:23:19 +0000
Message-ID: <513610.c4345122281@nixpkgs.nixlore.dev>
In-Reply-To: <513610@nixpkgs.nixlore.dev>
References: <513610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513610#issuecomment-4345122281
X-GitHub-Login: psentee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, it could be better communicated and maybe introduced gradually with some kind of deprecation warning (if possible). But I'd personally consider this change a (workaround-breaking) bugfix that's good on its own, even if it didn't come with performance improvements.
