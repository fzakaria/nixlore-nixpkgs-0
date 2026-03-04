From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xla: build for aarch64-linux too
Date: Wed, 04 Mar 2026 14:24:16 +0000
Message-ID: <496140.c3997874071@nixpkgs.nixlore.dev>
In-Reply-To: <496140@nixpkgs.nixlore.dev>
References: <496140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496140#issuecomment-3997874071
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up that as maintainer I do not use/need aarch64-darwin so keeping that build green will be the onus of others. Unfortunately I cannot afford to maintain every target. I am even planning on removing the aarch64-darwin target that I previously added now that I have realized it's incompatible with a version upgrade in https://github.com/NixOS/nixpkgs/pull/495323#event-23231535523.
