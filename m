From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nasm: 2.16.03 -> 3.01
Date: Sat, 04 Oct 2025 20:44:56 +0000
Message-ID: <448623.c3368529234@nixpkgs.nixlore.dev>
In-Reply-To: <448623@nixpkgs.nixlore.dev>
References: <448623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448623#issuecomment-3368529234
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build at least `x264`: "common/x86/mc-a.asm:1335: warning: absolute address can not be RIP-relative [-w+ea-absolute"
