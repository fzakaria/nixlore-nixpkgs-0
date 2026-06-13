From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] supercollider: re-enable QtWebEngine and enable compiler optimizations
Date: Sat, 13 Jun 2026 21:09:48 +0000
Message-ID: <530004.c4699800310@nixpkgs.nixlore.dev>
In-Reply-To: <530004@nixpkgs.nixlore.dev>
References: <530004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530004#issuecomment-4699800310
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should probably just drop the "add compiler optimization flag" commits, because those do nothing, essentially. And commit conventions mean you probably shouldn't have the commit and later undo it in the same PR.
