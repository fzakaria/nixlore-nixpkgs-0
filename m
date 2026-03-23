From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: remap rustc store path to break rust-src closure leak
Date: Mon, 23 Mar 2026 17:14:27 +0000
Message-ID: <502714.r3993280082@nixpkgs.nixlore.dev>
In-Reply-To: <502714@nixpkgs.nixlore.dev>
References: <502714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502714#pullrequestreview-3993280082
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested both with `rust-src` and without, as well as that this actually fixes the issue in question. Thanks!

Reviewed-by: winterqt <winterqt@users.noreply.github.com>
