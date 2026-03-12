From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-signal: 26.02 -> 26.02.2
Date: Thu, 12 Mar 2026 08:52:08 +0000
Message-ID: <498655.c4045021737@nixpkgs.nixlore.dev>
In-Reply-To: <498655@nixpkgs.nixlore.dev>
References: <498655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498655#issuecomment-4045021737
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I couldn't get rid of the wrapper though. One needs to set the `BORING_BSSL_PATH` env var to make the compilation of `boring-sys` work. This directory needs to include `lib from boringssl.out` and `include from boringssl.dev`. This may differ from signal-desktop? Feel free to correct me.

I haven't tried it yet but can we use `BORING_BSSL_INCLUDE_PATH` to specify the separate `dev` output for includes?
