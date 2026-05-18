From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringboard: 0.14.0-unstable-2026-01-19 -> 0.16.2
Date: Mon, 18 May 2026 16:59:28 +0000
Message-ID: <520197.c4479937461@nixpkgs.nixlore.dev>
In-Reply-To: <520197@nixpkgs.nixlore.dev>
References: <520197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520197#issuecomment-4479937461
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tbutter Did you try with the code from https://github.com/SUPERCILEX/clipboard-history/commits/stable/ ? Regular ringboard indeed needs nightly, but in the above link are branches that compile with rust stable.

It works with RUSTC_BOOTSTRAP with a really small patch. Do you prefer the larger patch to make it work without RUSTC_BOOTSTRAP?
