From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] unbound: 1.25.0 -> 1.25.1
Date: Thu, 21 May 2026 22:36:27 +0000
Message-ID: <522817.r4341218588@nixpkgs.nixlore.dev>
In-Reply-To: <522817@nixpkgs.nixlore.dev>
References: <522817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522817#pullrequestreview-4341218588
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built `unbound` on x86_64-linux, and everything seems fine. Also applied an identical override to `unbound-full` for `services.unbound.package` on my (unstable) systems and things seem to work there.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
