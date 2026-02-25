From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo-unwrapped: 2.7.6 -> 2.8.12
Date: Wed, 25 Feb 2026 13:13:38 +0000
Message-ID: <485074.c3959178995@nixpkgs.nixlore.dev>
In-Reply-To: <485074@nixpkgs.nixlore.dev>
References: <485074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485074#issuecomment-3959178995
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would also fix the build of turbo on staging-next (the next time `master` is merged into `staging-next`).

Staging has been merged into master by now. Turbo fails (probably because of the rust update to `1.93.0`) now. This update is pretty much essential now as turbo and packages that depend on it can't be built right now.

Jobs: https://hydra.nixos.org/job/nixos/unstable/nixpkgs.turbo-unwrapped.x86_64-linux
