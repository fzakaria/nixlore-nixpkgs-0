From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musl: move libc.a and friends to the dev output
Date: Sat, 24 Oct 2026 22:58:27 +0000
Message-ID: <577666.c6390608373@nixpkgs.nixlore.dev>
In-Reply-To: <577666@nixpkgs.nixlore.dev>
References: <577666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577666#issuecomment-6390608373
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `glibc` places these in its `static` output (except for libc_nonshared.a). actually there's a PR to do the same with musl but it's in draft: https://github.com/NixOS/nixpkgs/pull/568099
> 
> does that also achieve the closure improvements? sounds like the other PR is just blocked on validation: i could build my machines against it tomorrow/next day and do that work if there's interest in it.

Definitely interested in this! I'm not too opinionated on the solution, I have not worked too much with this particular part of nixpkgs. I've done some basic validation thus far with these changes, I'm happy to move this to an output named static or go with another PR. Just let me know!
