From: "Conni2461" <Conni2461@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: Fix building with Lua
Date: Thu, 16 Jul 2026 06:34:12 +0000
Message-ID: <539913.c4988915837@nixpkgs.nixlore.dev>
In-Reply-To: <539913@nixpkgs.nixlore.dev>
References: <539913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539913#issuecomment-4988915837
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue is that both `withLua = true` and `withLua = false` should build successfully. It appears that `withLua = false` on aarch64-darwin fails to build for this PR. So while it fixes the `withLua = true` build, it potentially introduces a regression.

Can you help me reproduce this, it builds successfully for me (see my previous message). I'll post a full nixpkgs-review shortly for `withLua = false`

Also the same issue wasnt a blocking factor last time: https://github.com/NixOS/nixpkgs/pull/519492#issuecomment-4433666855 and it resulted in a working build with hydra: https://hydra.nixos.org/job/nixpkgs/unstable/dovecot_2_3.aarch64-darwin https://hydra.nixos.org/job/nixpkgs/unstable/dovecot_2_4.aarch64-darwin Maybe its an issue with [nixpkgs-review-gha](https://github.com/Defelo/nixpkgs-review-gha)
