From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pulumi: 3.192.0 -> 3.253.0
Date: Thu, 23 Jul 2026 15:25:57 +0000
Message-ID: <536699.c5060234857@nixpkgs.nixlore.dev>
In-Reply-To: <536699@nixpkgs.nixlore.dev>
References: <536699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536699#issuecomment-5060234857
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In short, the failures are a subset of Py3.14 packages, all with
> 
> > ModuleNotFoundError: No module named 'pkg_resources'

I believe this can go as-is (modulo a rebase/autosquash) once someone else reviews the PR; the failing derivations aren't currently built by hydra anyhow, due to a failed dep.
