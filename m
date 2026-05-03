From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: pass result of lib.systems.equals around rather than recomputing
Date: Sun, 03 May 2026 11:51:23 +0000
Message-ID: <516034.r4216268343@nixpkgs.nixlore.dev>
In-Reply-To: <516034@nixpkgs.nixlore.dev>
References: <516034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516034#pullrequestreview-4216268343
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm by no means a GCC packaging expert, but this seems to be both code readability improvement and it does make eval slightly faster (3% less mean clock cycles for `hello`, but it's noisy so hard to say that it's statistically significant).

Reviewed-by: xokdvium <xokdvium@users.noreply.github.com>
