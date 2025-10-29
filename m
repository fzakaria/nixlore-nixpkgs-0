From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.packagesFromDirectory`: restore `recurseIntoDirectory` argument
Date: Wed, 29 Oct 2025 21:51:38 +0000
Message-ID: <437251.c3464260263@nixpkgs.nixlore.dev>
In-Reply-To: <437251@nixpkgs.nixlore.dev>
References: <437251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437251#issuecomment-3464260263
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel pretty silly right now — I went to write such a test and couldn't produce one. I don't know how I didn't figure this out before; I think the default value of `newScope` being a `throw` confused me. Sorry for all the trouble!
