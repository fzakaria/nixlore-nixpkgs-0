From: "jeafleohj" <jeafleohj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: fix typo in dependency webrtc-sys
Date: Sat, 06 Jun 2026 18:36:57 +0000
Message-ID: <527819.c4639991310@nixpkgs.nixlore.dev>
In-Reply-To: <527819@nixpkgs.nixlore.dev>
References: <527819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527819#issuecomment-4639991310
X-GitHub-Login: jeafleohj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the contribution to nixpkgs! 😄

While reviewing PR #528330, I was able to build Codex on Darwin without this change, so I have not been able to reproduce a nixpkgs build failure so far.

Would you happen to have logs for the failure this patch addresses?

Unless I'm missing something, this change appears to carry only the `Appkit` -> `AppKit` framework spelling fix from upstream's `webrtc-sys_hermetic_darwin_sysroot.patch`

The upstream patch contains a number of additional changes related to the Bazel build path and Darwin SDK handling, while nixpkgs builds Codex through Cargo. Because of that, I'm not entirely sure which concrete nixpkgs build failure this PR is expected to resolve, unless the issue only manifests in specific Darwin environments
