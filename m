From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: zlib: switch to CMake
Date: Thu, 19 Feb 2026 14:09:53 +0000
Message-ID: <491862.c3927541359@nixpkgs.nixlore.dev>
In-Reply-To: <491862@nixpkgs.nixlore.dev>
References: <491862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491862#issuecomment-3927541359
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a fix in flight for these failing tests by restoring the `zlib.static` sub-package on non-Windows targets. I'll submit a PR against your branch if my local tests work out.
