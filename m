From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python314Packages.numpy: fix build with python3.14.1
Date: Sat, 27 Dec 2025 02:15:04 +0000
Message-ID: <474476.c3693575185@nixpkgs.nixlore.dev>
In-Reply-To: <474476@nixpkgs.nixlore.dev>
References: <474476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474476#issuecomment-3693575185
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, does it fail consistently on aarch64-darwin? Maybe we should ignore it at this moment and just trigger rebuild, since most builds on staging-next is already done. Similar to https://github.com/NixOS/nixpkgs/pull/473859

numpy seems to be fine on other platforms: https://hydra.nixos.org/eval/1821448?filter=numpy&compare=1821437&full=#tabs-still-succeed
