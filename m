From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.clr: do not define __noinline__ for host compilers
Date: Fri, 02 Oct 2026 10:45:06 +0000
Message-ID: <568812.c5950660134@nixpkgs.nixlore.dev>
In-Reply-To: <568812@nixpkgs.nixlore.dev>
References: <568812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568812#issuecomment-5950660134
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a nitpick per the commit conventions I believe this two commits should be squashed ( https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions )

fixed this by reordering the cleanup of old mess first and having the new change be already matching gaetan's style
