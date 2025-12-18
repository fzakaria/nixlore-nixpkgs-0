From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.onetbb: mark unsupported
Date: Thu, 18 Dec 2025 04:02:49 +0000
Message-ID: <471845.r3590655389@nixpkgs.nixlore.dev>
In-Reply-To: <471845@nixpkgs.nixlore.dev>
References: <471845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471845#pullrequestreview-3590655389
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/468552

i'd prefer to rewrite the fix in a way that's eligible for master (i.e. condition the new flags behind `isStatic`, so as to fix it without triggering any rebuilds for most users), or wait for [the next staging -> master merge](https://github.com/NixOS/nixpkgs/pull/471587)
