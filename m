From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] idris2: Move to by-name, clean-up, add `withPackages` helper, make unwrapped compiler
Date: Mon, 22 Sep 2025 15:27:01 +0000
Message-ID: <445120.c3319733226@nixpkgs.nixlore.dev>
In-Reply-To: <445120@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120#issuecomment-3319733226
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why introduce the unwrapped/wrapped pattern here? I know this means you don't need to rebuild the unwrapped derivation to change the wrapped one, but is that the only gain in this case or are there other reasons?

The biggest one is the `idris2.withPackages (p: [ p.foo ] )` pattern not resulting in double wrapping.
