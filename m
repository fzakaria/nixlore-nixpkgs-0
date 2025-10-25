From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 2.5.7 -> 2.5.9
Date: Sat, 25 Oct 2025 19:08:01 +0000
Message-ID: <453099.c3447409206@nixpkgs.nixlore.dev>
In-Reply-To: <453099@nixpkgs.nixlore.dev>
References: <453099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453099#issuecomment-3447409206
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you can disable tests, it's the BSD socket tests that fail on Darwin. 

From bisecting, we're good at [merge staging-next to staging](https://github.com/NixOS/nixpkgs/commit/9a9c9c0797af ("merge staging-next to staging), but broken after the next commit https://github.com/NixOS/nixpkgs/pull/445094
