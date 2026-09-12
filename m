From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun: add web assembly engines
Date: Sat, 12 Sep 2026 22:24:28 +0000
Message-ID: <562695.c5649087935@nixpkgs.nixlore.dev>
In-Reply-To: <562695@nixpkgs.nixlore.dev>
References: <562695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562695#issuecomment-5649087935
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

👆 Added wasmer & wamr too (default off). After the PR gets merged, I'll add Spin too. It needs a little bit more work. crun expects a static spin, but nixpkgs is using a precompiled dynamic build, so I'll have to rewrite spin first.
