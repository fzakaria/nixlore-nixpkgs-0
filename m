From: "LambdaBytes" <LambdaBytes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sping: init at 1.6.0
Date: Mon, 19 Oct 2026 16:00:12 +0000
Message-ID: <569222.c6271493647@nixpkgs.nixlore.dev>
In-Reply-To: <569222@nixpkgs.nixlore.dev>
References: <569222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569222#issuecomment-6271493647
X-GitHub-Login: LambdaBytes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 both points are addressed in 2352d410e: /sbin/ifconfig now comes from darwin.network_cmds in postPatch (no skipped test), and the changelog suggestion is applied. sheeeng's nixpkgs-review is green on x86_64-linux, aarch64-linux and aarch64-darwin. Could you take another look when you have time?

Upstream has since released 1.7.1. I can bump this PR to it before merging if you prefer, or send the update after this one lands.

Thanks!
