From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: remove refs to LLVM static libs that bloated closure
Date: Sun, 04 Oct 2026 10:15:59 +0000
Message-ID: <562660.c5978937363@nixpkgs.nixlore.dev>
In-Reply-To: <562660@nixpkgs.nixlore.dev>
References: <562660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562660#issuecomment-5978937363
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for merging.

As said above I'm fine with this as a stopgap, but I'd like to switch to dynamic linking once the llvm situation improved (or provide two bcc variants if there are strong reasons to want to make the bcc closure smaller, but tbh bcc is a dev tool and I don't see the point of optimizing too hard for this specific closure size over the full system closure size, for production you'd be better served with the libbpf-tools binaries (WIP https://github.com/NixOS/nixpkgs/pull/488231/ - I believe these would be small and not depend on llvm at all))

I searched open issues but couldn't find anything, is there somewhere I could watch?
