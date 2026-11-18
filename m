From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mautrix-signal: 26.10 -> 26.11, modernize; libsignal-ffi: 0.105.0 -> 0.106.1
Date: Wed, 18 Nov 2026 21:41:15 +0000
Message-ID: <589341.c6992448224@nixpkgs.nixlore.dev>
In-Reply-To: <589341@nixpkgs.nixlore.dev>
References: <589341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589341#issuecomment-6992448224
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SchweGELBin: goolm is the default in mautrix-go now: https://github.com/mautrix/go/pull/695, the same change has been made to gomuks: https://github.com/gomuks/gomuks/commit/f26a63b708423c0ad9943017ae05b51dc467543f

so given those, it's very likely 26.12 will make goolm default for mautrix bridges as well. speaking with upstream, he doesn't believe it needs to be treated as a breaking change or anything. my opinion would probably be to start defaulting `withGoolm` to true at that update, eventually removing libolm support entirely. for NixOS 26.11, we should probably keep the default as libolm
