From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: add license information
Date: Wed, 05 Aug 2026 13:16:55 +0000
Message-ID: <540767.c5192219954@nixpkgs.nixlore.dev>
In-Reply-To: <540767@nixpkgs.nixlore.dev>
References: <540767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540767#issuecomment-5192219954
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And yes, I made a [new override](https://github.com/Kupac/nixpkgs/commit/0a9eb9954efe5cc9d5226e4fa0f16b5a15544c7b) which would allow us to manually fix licenses that were not detected. Only that each value would have to be wrapped in `[ ]` to have the required type (list).
