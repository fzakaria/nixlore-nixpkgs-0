From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vvvvvv
Date: Wed, 29 Jul 2026 14:49:54 +0000
Message-ID: <529759.c5119403434@nixpkgs.nixlore.dev>
In-Reply-To: <529759@nixpkgs.nixlore.dev>
References: <529759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529759#issuecomment-5119403434
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If fetching from the site is unreliable, it might be worth just moving to `requireFile` anyway?

For me it seems to be back to not requiring the JS challenge, but if it keeps being toggled then it makes the derivation flaky
