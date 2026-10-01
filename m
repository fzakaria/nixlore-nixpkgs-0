From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smplayer: add flag -Wunused-but-set-variable=0
Date: Thu, 01 Oct 2026 13:08:02 +0000
Message-ID: <569019.r5379634377@nixpkgs.nixlore.dev>
In-Reply-To: <569019@nixpkgs.nixlore.dev>
References: <569019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569019#pullrequestreview-5379634377
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like a reasonable enough choice

also, not an effect of this pr, but fyi that `enableParallelBuilding = true;` will likely make your life *so* much more pleasant with this package. it's rather slow to build on my machine otherwise.z

edit: thanks github for leaving this comment twice…
