From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.orjson: fix build for riscv64
Date: Thu, 29 Jan 2026 15:22:16 +0000
Message-ID: <460890.c3818373274@nixpkgs.nixlore.dev>
In-Reply-To: <460890@nixpkgs.nixlore.dev>
References: <460890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460890#issuecomment-3818373274
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > as it can no longer be applied since the orjson upgraded to 3.11.4? ([502fa13](https://github.com/NixOS/nixpkgs/commit/502fa133fe563c8bb44ca834ed8178d008582741))
> 
> That's why it's better to apply patches unconditionally.

Totally. Will do that next time.

I would prefer to upstream the changes, but they got rejected without comment by the maintainer. Maybe someone here can help? https://github.com/ijl/orjson/pull/609
