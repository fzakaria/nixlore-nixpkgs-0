From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.16.1 -> 8.17.1
Date: Sun, 31 Aug 2025 18:35:11 +0000
Message-ID: <429195.c3240328165@nixpkgs.nixlore.dev>
In-Reply-To: <429195@nixpkgs.nixlore.dev>
References: <429195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429195#issuecomment-3240328165
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may be worth updating the haskell bindings manually for master and reverting that change on haskell-updates again, as long as the version is compatible with gi-* packages already on master. It may take weeks for haskell-updates to propagate to master still.
