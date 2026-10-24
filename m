From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musl: move libc.a and friends to the dev output
Date: Sat, 24 Oct 2026 20:59:48 +0000
Message-ID: <577666.c6389467593@nixpkgs.nixlore.dev>
In-Reply-To: <577666@nixpkgs.nixlore.dev>
References: <577666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577666#issuecomment-6389467593
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`glibc` places these in its `static` output (except for libc_nonshared.a). actually there's a PR to do the same with musl but it's in draft: https://github.com/NixOS/nixpkgs/pull/568099

does that also achieve the closure improvements? sounds like the other PR is just blocked on validation: i could build my machines against it tomorrow/next day and do that work if there's interest in it.
