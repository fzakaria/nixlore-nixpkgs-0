From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: Add `passthru.updateScript` to package
Date: Thu, 20 Nov 2025 17:55:04 +0000
Message-ID: <462390.c3559331409@nixpkgs.nixlore.dev>
In-Reply-To: <462390@nixpkgs.nixlore.dev>
References: <462390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462390#issuecomment-3559331409
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took me a bit of trial and error, but overall a good learning experiences. Turns out there's a lot to git(1) that I didn't know!

https://github.com/NixOS/nixpkgs/pull/463529 opened to manually backport. The conflict was `fetchpatch` in the package inputs.
