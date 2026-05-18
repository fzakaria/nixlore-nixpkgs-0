From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esh: 0.1.1 -> 0.3.2
Date: Mon, 18 May 2026 18:06:37 +0000
Message-ID: <516334.c4480483903@nixpkgs.nixlore.dev>
In-Reply-To: <516334@nixpkgs.nixlore.dev>
References: <516334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516334#issuecomment-4480483903
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did some small testing with the templating, looks overall good to me, no runtime issues. Here are some of my thoughts on the changes:
> 
> * It's probably best to provide some comments on why the tests were skipped to make our lives easier in the future.
> * Adding `gawk` and `gnused` to the `buildInputs` shouldn't be necessary since we are already manually patching the interpreters but I could be wrong on this.

Thank you!

I also managed to make the 2 tests work by adding coreutils replacements in these tests for cut/rev.
