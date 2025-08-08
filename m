From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fex: 2507.1 -> 2508.1
Date: Fri, 08 Aug 2025 21:17:51 +0000
Message-ID: <431921.c3169329874@nixpkgs.nixlore.dev>
In-Reply-To: <431921@nixpkgs.nixlore.dev>
References: <431921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431921#issuecomment-3169329874
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DieracDelta Cross-compiling from x86_64 doesn't work for Fex, you have to compile natively or in a VM (be mindful of the 4k page size requirement).
