From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gwq: init at 0.1.1
Date: Mon, 19 Jan 2026 14:12:06 +0000
Message-ID: <465521.r3678286981@nixpkgs.nixlore.dev>
In-Reply-To: <465521@nixpkgs.nixlore.dev>
References: <465521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465521#pullrequestreview-3678286981
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recommend adding `installCheckPhase` for new packages. `versionCheckHook` is the easiest option.

https://github.com/NixOS/nixpkgs/blob/8daa5f27288a0362db473adf651fbd7bef4a5c42/doc/stdenv/passthru.chapter.md?plain=1#L77-L93

https://github.com/NixOS/nixpkgs/blob/bf10851c5ef7ec4371865c5ee565812cbbd43265/doc/hooks/versionCheckHook.section.md?plain=1#L1-L38
