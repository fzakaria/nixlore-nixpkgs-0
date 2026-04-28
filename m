From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu: Add Canokey and Ceph support by default in the full QEMU package
Date: Tue, 28 Apr 2026 09:07:17 +0000
Message-ID: <514045.c4333841711@nixpkgs.nixlore.dev>
In-Reply-To: <514045@nixpkgs.nixlore.dev>
References: <514045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514045#issuecomment-4333841711
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'd drop the extraneous commit message trailers as well. They're not meaningful in Nixpkgs.
> 
> Is there anything these days in the Git metadata to track commits across multiple release branches in Nixpkgs that Nixpkgs is adopting?

We use the standard "cherry-picked from commit" message inserted by `git cherry-pick -x` and our backport automation.
