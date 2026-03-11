From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-signal: 26.02 -> 26.02.2
Date: Wed, 11 Mar 2026 23:36:02 +0000
Message-ID: <498655.c4042904065@nixpkgs.nixlore.dev>
In-Reply-To: <498655@nixpkgs.nixlore.dev>
References: <498655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498655#issuecomment-4042904065
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much for your help Hythera!
Of course it were such simple fixes for boringssl and libsignal-ffi...

I couldn't get rid of the wrapper though.
One needs to set the `BORING_BSSL_PATH` env var to make the compilation of `boring-sys` work.
This directory needs to include `lib from boringssl.out` and `include from boringssl.dev`.
This may differ from signal-desktop? Feel free to correct me.
