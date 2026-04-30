From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deno
Date: Thu, 30 Apr 2026 13:06:08 +0000
Message-ID: <511900.c4352691428@nixpkgs.nixlore.dev>
In-Reply-To: <511900@nixpkgs.nixlore.dev>
References: <511900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511900#issuecomment-4352691428
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deno has full LTO enabled: https://github.com/denoland/deno/blob/730198323c2532c316f2d01b7566e70b8c859f17/Cargo.toml#L473

The `checkPhase` is what's failing for me, might be worth changing that over to a `debug` build, see #491095.
