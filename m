From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modular services tracking
Date: Tue, 03 Mar 2026 19:31:59 +0000
Message-ID: <428084.c3993092649@nixpkgs.nixlore.dev>
In-Reply-To: <428084@nixpkgs.nixlore.dev>
References: <428084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428084#issuecomment-3993092649
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mass conversion of service I am hoping for it totally separate from support other init systems to be clear. I don't really mind modular services "case analysis" approach to systemd/finit/whatever, but supporting new things no matter the approach is simple a more creative process that should be done separately from any mass conversions.

And FWIW, the thing I most want to dedup with first is not home-manager or nix-darwin but Nix BSD, since it is a more "apples to apples" with (Linux) NixOS.
