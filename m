From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hg-git: fix build failure
Date: Fri, 20 Mar 2026 16:17:22 +0000
Message-ID: <501498.c4099347224@nixpkgs.nixlore.dev>
In-Reply-To: <501498@nixpkgs.nixlore.dev>
References: <501498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501498#issuecomment-4099347224
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff LGTM - But is there an issue for this opened upstream ? Where we could submit a patch and use an upstream patch instead of a local patch ?

We could, but at the same time the version of dulwich is [well specified in the setup.cfg](https://foss.heptapod.net/mercurial/hg-git/-/blob/branch/default/setup.cfg?ref_type=heads#L21) to be one where this change is not needed (`dulwich>=0.22.1,<0.25.0`). So I am not sure if an upstream patch would be needed, since it is entirely due to nixpkgs having a more up to date dependency than what's needed (`1.1.0`).
