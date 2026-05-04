From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yadm: allow omitting some dependencies
Date: Mon, 04 May 2026 23:37:09 +0000
Message-ID: <516675.c4375347012@nixpkgs.nixlore.dev>
In-Reply-To: <516675@nixpkgs.nixlore.dev>
References: <516675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516675#issuecomment-4375347012
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropped the addition of `yadmMinimal` to please CI. Otherwise it complains that a new package does not set `__structuredAttrs` & `strictDeps`. Properly fixing that probably requires changes to `resholve.mkDerivation`
