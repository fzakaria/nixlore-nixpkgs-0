From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: 1.3.1 -> 1.3.2
Date: Tue, 10 Mar 2026 12:05:43 +0000
Message-ID: <491464.c4030903430@nixpkgs.nixlore.dev>
In-Reply-To: <491464@nixpkgs.nixlore.dev>
References: <491464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491464#issuecomment-4030903430
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as mentioned in #497549, this release seems to include an unmentioned [breaking change](https://github.com/madler/zlib/commit/7e6f0784cc0c33e8d5fcb368248168c6656f73c8) that requires all minizip dependants to be patched. I'd suggest reverting that change in the meantime (or better yet, supporting both usages to allow transition) at least in stable
