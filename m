From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] libuv: fix tests on i686
Date: Sat, 10 Oct 2026 05:49:48 +0000
Message-ID: <572013.c6094363467@nixpkgs.nixlore.dev>
In-Reply-To: <572013@nixpkgs.nixlore.dev>
References: <572013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572013#issuecomment-6094363467
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failure got worked around by a274559541a452dea5e8570f97afa2524d623ee5 so we probably want to revert that alongside, and it makes the whole thing less urgent.  Maybe we could even defer it after libuv update, if they release soon.
