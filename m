From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringboard: 0.14.0-unstable-2026-01-19 -> 0.16.2
Date: Mon, 18 May 2026 16:37:58 +0000
Message-ID: <520197.c4479772956@nixpkgs.nixlore.dev>
In-Reply-To: <520197@nixpkgs.nixlore.dev>
References: <520197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520197#issuecomment-4479772956
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tbutter The workaround for rust 1.94 is not needed anymore: #510674

I think it needs rust nightly. I tried with 1.95 to disable either RUSTC_BOOTSTRAP and/or the patch and seems both are still required.
