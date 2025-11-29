From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: 0.8.1 -> 0.8.2
Date: Sat, 29 Nov 2025 10:26:58 +0000
Message-ID: <466188.c3591544601@nixpkgs.nixlore.dev>
In-Reply-To: <466188@nixpkgs.nixlore.dev>
References: <466188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466188#issuecomment-3591544601
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it wants to load libEGL too: https://github.com/flightlessmango/MangoHud/compare/v0.8.1...v0.8.2#diff-855080ab08cbc2b5c51f7c6370b1b9d295a41987f6ba12f749cb4a2f2f9b3afeR42

And we haven't patched it. Will it cause a problem for us?
