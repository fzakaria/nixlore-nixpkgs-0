From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmnl: add dev output
Date: Wed, 21 Jan 2026 14:05:40 +0000
Message-ID: <482263.r3687425353@nixpkgs.nixlore.dev>
In-Reply-To: <482263@nixpkgs.nixlore.dev>
References: <482263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482263#pullrequestreview-3687425353
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works as expected, thanks. Haven't tested this thoroughly (let one build run for ~an hour before giving up), but AFAICT grepping through the repo the lib is only used in `buildInputs`/`nativeBuildInputs` where this shouldn't cause any breakage.

Reviewed-by: maevii <maevii@users.noreply.github.com>
