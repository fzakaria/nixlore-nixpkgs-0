From: "flashonfire" <flashonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen-unwrapped: use clang from rustc instead of rustPlatform
Date: Tue, 10 Nov 2026 15:16:59 +0000
Message-ID: <586150.c6771153124@nixpkgs.nixlore.dev>
In-Reply-To: <586150@nixpkgs.nixlore.dev>
References: <586150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586150#issuecomment-6771153124
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah makes sense. Do you have an example of a package that was broken with this change? If so it would be nice to make a passthru test with it.

I stumbled on this while trying to fix aws-lc cross compile with the recent moves in the rust ecosystem. I have a followup pr ready: #586178
I guess we could add this one as a test afterwards?
