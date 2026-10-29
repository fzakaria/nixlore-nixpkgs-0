From: "rosscarter154" <rosscarter154@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: fix static builds
Date: Thu, 29 Oct 2026 18:19:43 +0000
Message-ID: <576043.c6504855350@nixpkgs.nixlore.dev>
In-Reply-To: <576043@nixpkgs.nixlore.dev>
References: <576043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576043#issuecomment-6504855350
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for clarifying, I'll merge when ready. @rosscarter154 can you remove the `--disable-shared` / `--enable-static` flags since they're already added automatically? Sounds like you tested that and it's working correctly but haven't pushed the removal yet.

Yup, specifically we did our testing with just --no-dl
