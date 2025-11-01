From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.90.0 -> 1.91.0
Date: Sat, 01 Nov 2025 14:23:37 +0000
Message-ID: <457185.c3476416546@nixpkgs.nixlore.dev>
In-Reply-To: <457185@nixpkgs.nixlore.dev>
References: <457185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457185#issuecomment-3476416546
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problematic upstream PR and code path for reference:

https://github.com/rust-lang/rust/pull/137457

https://github.com/rust-lang/rust/blob/f8297e351a40c1439a467bbbb6879088047f50b3/src/bootstrap/src/core/sanity.rs#L332-L348
