From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mdbook-linkcheck2: init at 0.12.0
Date: Fri, 06 Mar 2026 21:46:18 +0000
Message-ID: <491741.r3906196502@nixpkgs.nixlore.dev>
In-Reply-To: <491741@nixpkgs.nixlore.dev>
References: <491741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491741#pullrequestreview-3906196502
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for putting this together, @Scandiravian! I pushed a few changes to your branch:

- Bumped to 0.12.0 (from 0.11.0)
- Dropped the openssl/pkg-config build inputs — reqwest 0.13 uses rustls now, so they're no longer needed
- Tweaked `meta.description` to conform with the nixpkgs guidelines (no leading article, no self-reference)

I've rebased onto the latest `staging-nixos` as well. Going to do a build and then merge this.
