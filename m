From: "crueter" <crueter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eden: General comments
Date: Sun, 22 Feb 2026 18:44:34 +0000
Message-ID: <493088.c3941512289@nixpkgs.nixlore.dev>
In-Reply-To: <493088@nixpkgs.nixlore.dev>
References: <493088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493088#issuecomment-3941512289
X-GitHub-Login: crueter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, through `sysconf(_SC_PAGESIZE)`. A build flag/compile-time detection wouldn't work anyways since our AppImages are designed to be universal (sans whatever's going on in Steam Deck land).
