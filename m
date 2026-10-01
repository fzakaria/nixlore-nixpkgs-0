From: "tingerrr" <tingerrr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tytanic: improve package file structure and add maintainers
Date: Thu, 01 Oct 2026 07:57:24 +0000
Message-ID: <485667.c5927259701@nixpkgs.nixlore.dev>
In-Reply-To: <485667@nixpkgs.nixlore.dev>
References: <485667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485667#issuecomment-5927259701
X-GitHub-Login: tingerrr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I don't think other projects get any special treatment for this kind of thing. Requiring multiple Tytanic versions for checking backwards compatibility of packages is not just a problem for nixpkgs. I have a few ideas of how to resolve that in the future, but for now I think the best thing one can do is use caches, GC roots, or multiple nixpkgs versions for versions of the package that they use frequently.

@Andrew15-5 could you bump to the 0.4.1, since nixpkgs#typst is at 0.15.1 now. You can add me to the maintainers too.
