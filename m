From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored copies of libz in Rust crates
Date: Mon, 02 Nov 2026 10:46:14 +0000
Message-ID: <570946.c6575202171@nixpkgs.nixlore.dev>
In-Reply-To: <570946@nixpkgs.nixlore.dev>
References: <570946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570946#issuecomment-6575202171
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can inspect the dependency tree using `cargo tree` and see if there are any C dependencies, these crates usually end in `-sys`.
Another option would be to build your package on the staging-next branch, where it will fail to build if it contains some of the commonly vendored dependencies.
