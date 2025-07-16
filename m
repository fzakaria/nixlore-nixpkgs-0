From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libeufin: update deps
Date: Wed, 16 Jul 2025 14:36:00 +0000
Message-ID: <425714.c3078892078@nixpkgs.nixlore.dev>
In-Reply-To: <425714@nixpkgs.nixlore.dev>
References: <425714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425714#issuecomment-3078892078
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `aarch64-darwin`
> ❌ 1 package failed to build:

Building with the sandbox enabled has been an issue for a while, but it should be fine since it's disabled on non-Linux platforms by default. This said, I'm not against removing libeufin support for darwin since no other Taler dependency is targeting it anyways.
