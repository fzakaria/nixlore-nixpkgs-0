From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitbutler: 0.19.7 -> 0.19.9
Date: Sat, 09 May 2026 10:57:01 +0000
Message-ID: <512457.c4412355830@nixpkgs.nixlore.dev>
In-Reply-To: <512457@nixpkgs.nixlore.dev>
References: <512457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512457#issuecomment-4412355830
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin eval is dropped because `turbo-unwrapped` pulls in `kdePackages.extra-cmake-modules` (KF6, Linux-only). From my understanding, its unfixable in this PR and also unrelated.
