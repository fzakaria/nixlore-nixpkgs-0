From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: run pre/post hooks automatically
Date: Sat, 10 Oct 2026 14:55:48 +0000
Message-ID: <570194.c6098788105@nixpkgs.nixlore.dev>
In-Reply-To: <570194@nixpkgs.nixlore.dev>
References: <570194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570194#issuecomment-6098788105
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I built `hello` on my laptop with this patch. I tried to build `arrow-adbc` which does some unconventional things with hooks, but I don't have enough cpu-time to rebuild whole closure (LLVM, gcc). Any more suggestions what should I check? Any more reviews?
