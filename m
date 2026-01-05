From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: set argv to unwrapped binary name
Date: Mon, 05 Jan 2026 15:07:07 +0000
Message-ID: <476929.c3710816001@nixpkgs.nixlore.dev>
In-Reply-To: <476929@nixpkgs.nixlore.dev>
References: <476929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476929#issuecomment-3710816001
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's also 2 more Firefox workarounds in that file for other drivers (adaptive_sync = false, no_fp16 = true), which previously didn't apply.

So it would make sense to backport this to stable even if we don't have mesa 25.3 there (which ships the asahi workarounds).
