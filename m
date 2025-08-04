From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun-krun: init at 1.22
Date: Mon, 04 Aug 2025 15:18:10 +0000
Message-ID: <427259.c3151210590@nixpkgs.nixlore.dev>
In-Reply-To: <427259@nixpkgs.nixlore.dev>
References: <427259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427259#issuecomment-3151210590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I decided to put this in an extra package to not interfer with the existing `crun` package, even tho `crun` is also an output binary (due to `krun` being a symlink to `crun` linked with appropriate libraries).
>
> If this should instead be an option enabled by a variable flag in crun, I can change it accordingly :)

Can you give an example of what would interfere there?

From a reviewer perspective this seems at first sight unnecessary as we duplicate quite some code and need to update both, so we would want to put it in the crun package. Also do we even need a flag for it?
