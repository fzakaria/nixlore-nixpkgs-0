From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: fix static builds
Date: Thu, 29 Oct 2026 17:27:05 +0000
Message-ID: <576043.c6503706723@nixpkgs.nixlore.dev>
In-Reply-To: <576043@nixpkgs.nixlore.dev>
References: <576043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576043#issuecomment-6503706723
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for clarifying, I'll merge when ready. @rosscarter154 can you remove the `--disable-shared` / `--enable-static` flags since they're already added automatically? Sounds like you tested that and it's working correctly but haven't pushed the removal yet.
