From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia.withPackages: two performance improvements
Date: Thu, 05 Nov 2026 10:52:00 +0000
Message-ID: <569972.r5783709823@nixpkgs.nixlore.dev>
In-Reply-To: <569972@nixpkgs.nixlore.dev>
References: <569972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569972#pullrequestreview-5783709823
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux. Verified that the General registry is no longer copied during closure resolution and stdlib recompilation is eliminated (Unicode, Mmap, etc. are correctly skipped and picked up from `${julia}/share/julia)`. LGTM!

Reviewed-by: taranarmo <taranarmo@users.noreply.github.com>
