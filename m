From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc966DebianBinary: fix evaling pname
Date: Thu, 08 Jan 2026 19:46:06 +0000
Message-ID: <478128.c3725476836@nixpkgs.nixlore.dev>
In-Reply-To: <478128@nixpkgs.nixlore.dev>
References: <478128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478128#issuecomment-3725476836
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Inviting myself ig, since CI didn't want to request my review)

Could prolly be written so `variantSuffix` is included only when a deb is used... But might make sense to just drop `variantSuffix` in general, since it's currently empty and only inherited from more normal GHC bins?
