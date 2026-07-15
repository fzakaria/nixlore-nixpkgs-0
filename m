From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.envisage
Date: Wed, 15 Jul 2026 14:29:04 +0000
Message-ID: <542236.c4981730918@nixpkgs.nixlore.dev>
In-Reply-To: <542236@nixpkgs.nixlore.dev>
References: <542236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542236#issuecomment-4981730918
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git bisect` points to the problem being introduced in 49928bd4ad0aa8fb021c1ac71e8dc5921abf9783..1e94a0307f544377e2f2332daa7fca2833a1adc3 / #535855.  That's a merge from staging, so there's a lot of potential culprits within that range.
