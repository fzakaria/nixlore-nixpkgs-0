From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git*: test t7703-repack-geometric.sh is flaky?
Date: Wed, 29 Apr 2026 15:53:29 +0000
Message-ID: <498789.c4345344712@nixpkgs.nixlore.dev>
In-Reply-To: <498789@nixpkgs.nixlore.dev>
References: <498789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498789#issuecomment-4345344712
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes! That fixing PR will by my favourite PR of the year when it lands - it's so annoying to have about a 50/50 chance of a large rebuild failing in the background because of one the various git builds choking on that test.
