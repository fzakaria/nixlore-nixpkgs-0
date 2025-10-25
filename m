From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bun: running a package with `bunx` throws error
Date: Sat, 25 Oct 2025 09:04:52 +0000
Message-ID: <437415.c3446321256@nixpkgs.nixlore.dev>
In-Reply-To: <437415@nixpkgs.nixlore.dev>
References: <437415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437415#issuecomment-3446321256
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suggested in [this thread](https://github.com/oven-sh/bun/discussions/10351), this issue appears to stem from Node.js shebangs and should theoretically be resolved by using the `--bun` flag. However, this flag did not work in my case. Installing `nodejs` alongside Bun resolved the issue instead.
