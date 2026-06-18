From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gfan: 0.6.2->0.7, license update
Date: Thu, 18 Jun 2026 21:59:26 +0000
Message-ID: <531438.c4746463120@nixpkgs.nixlore.dev>
In-Reply-To: <531438@nixpkgs.nixlore.dev>
References: <531438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531438#issuecomment-4746463120
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is definitely _not_ GPL2+. There is a function in lib.licenses for choice between licenses.
> 
> And I think what the macOS patch does should be at least in the commit message and better in a comment. The patch looks pretty mysetrious on its own.

@7c6f434c thanks for the review.  I used the `OR` function as you suggested and added a comment to above the MacOS patch in `package.nix`.  The only thing I'm not 100% sure about is why the `long int`->`long long` conversions are taking place, although it looks like the Macualay2 Homebrew tap was [doing the same thing](https://github.com/Macaulay2/homebrew-tap/blob/c6baf962c517548fa1476efef5bbfe997c3f053e/Formula/gfan.rb#L75) to build Gfan v0.7.  I'm sure @wegank knows.
