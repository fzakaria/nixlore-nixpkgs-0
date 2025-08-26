From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge haskell-updates into staging-next or master
Date: Tue, 26 Aug 2025 06:42:31 +0000
Message-ID: <427145.c3222832783@nixpkgs.nixlore.dev>
In-Reply-To: <427145@nixpkgs.nixlore.dev>
References: <427145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427145#issuecomment-3222832783
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But that would result in the `haskell-updates` branch containing changes from `staging`, which is the very thing that the current setup (periodically merging the merge-base of master/staging into `haskell-updates`, not `staging` itself) tries to avoid for fewer rebuilds.
