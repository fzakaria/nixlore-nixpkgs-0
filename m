From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.221.5 -> 0.222.2
Date: Sat, 07 Feb 2026 10:04:11 +0000
Message-ID: <487011.c3864079062@nixpkgs.nixlore.dev>
In-Reply-To: <487011@nixpkgs.nixlore.dev>
References: <487011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487011#issuecomment-3864079062
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd just wait for the next release that includes these fixes (title_bar specifically was fixed in another commit indeed, but that too has been merged already: https://github.com/zed-industries/zed/pull/48277/changes/850ba536dc6043630c139efa319713f2361eff9b), the release cadence of zed-editor is so short that I personally will not bother fixing it downstream.

But to answer your question at hand, you'll also need to update Cargo.lock _and_ make sure that fetchCargoVendor receives the patch, through cargoPatches: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#building-a-crate-with-an-absent-or-out-of-date-cargolock-file-building-a-crate-with-an-absent-or-out-of-date-cargolock-file
