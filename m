From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasm-bindgen-cli_0_2_130: init at 0.2.130
Date: Mon, 02 Nov 2026 06:46:50 +0000
Message-ID: <582081.r5732941325@nixpkgs.nixlore.dev>
In-Reply-To: <582081@nixpkgs.nixlore.dev>
References: <582081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582081#pullrequestreview-5732941325
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Gave this a pretty thorough spin on x86_64-linux, all good from my side.

Checked the crate against the crates.io checksum myself and the hashes line up, both fetchers re-fetch fine with `--check`, and the build is reproducible too. I also threw together a little test crate pinned to 0.2.130 and ran the output of every `--target` in node/deno (strings, classes, errors, callbacks, async, the works), plus the test runner. Everything behaved, and a 0.2.129 wasm gets the usual schema mismatch error like it should.

Nothing in-tree changes besides the alias. sable-next-unwrapped 2.3.0 needs exactly this version and builds fine with it.

LGTM!

Reviewed-by: LashaKamadadze <LashaKamadadze@users.noreply.github.com>
