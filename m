From: "toelke" <toelke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okapi-ed: init at 0.4.1
Date: Tue, 14 Apr 2026 14:38:57 +0000
Message-ID: <505206.c4244762908@nixpkgs.nixlore.dev>
In-Reply-To: <505206@nixpkgs.nixlore.dev>
References: <505206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505206#issuecomment-4244762908
X-GitHub-Login: toelke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, the derivation from the issue you linked is what I'd use here. [nk9/okapi#8 (comment)](https://github.com/nk9/okapi/issues/8#issuecomment-4158694335)

That's what I did now.

About the `Cargo.lock`: I had a problem building my derivation without `--impure` and the only solution that google brought up was to commit the `Cargo.lock`. And since I found other example doing that, I did. This way is way better!

From reading the differences between my solution and @iniw's, I guess wrapping the argument of `buildRustPackage` into a function is what helps here?
