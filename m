From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] fix pkgsMusl.stdenv
Date: Fri, 02 Jan 2026 23:19:49 +0000
Message-ID: <473403.r3624046965@nixpkgs.nixlore.dev>
In-Reply-To: <473403@nixpkgs.nixlore.dev>
References: <473403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473403#pullrequestreview-3624046965
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been running this patch stack on my toy msul VM just fine, so at least `x86_64-linux-musl` should be good with this. There are still other musl breaks from the last staging cycle, but this gets a large chunk of what was broken.

The changes to the extern stubs are trivial, and hexa pushed the bootstrap files to cache already. I believe we are only waiting for the tiny doc change suggested in https://github.com/NixOS/nixpkgs/pull/473403/files#r2649808444 now?
