From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wrangler on aarch64-darwin
Date: Wed, 27 May 2026 21:23:33 +0000
Message-ID: <524440.c4558784887@nixpkgs.nixlore.dev>
In-Reply-To: <524440@nixpkgs.nixlore.dev>
References: <524440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524440#issuecomment-4558784887
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's Node.js 24.14.1 (working) vs. 24.15.0 (failing). Both are using the same pnpm version (10.33.4).

@ryand56 Does your flake back this up? If you bump its Nixpkgs input to containing 24.15, can you repro the failures?
