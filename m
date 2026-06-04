From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] freetype: 2.14.2 -> 2.14.3
Date: Thu, 04 Jun 2026 13:16:54 +0000
Message-ID: <524002.r4428118342@nixpkgs.nixlore.dev>
In-Reply-To: <524002@nixpkgs.nixlore.dev>
References: <524002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524002#pullrequestreview-4428118342
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm. upstream changelogs look fine. diff is large but most of it does not appear to be code that we use, and the stuff that is seems non-breaking. also built `freetype` on x86_64-linux and aarch64-linux, and `freetype.passthru.tests` on x86_64-linux.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
