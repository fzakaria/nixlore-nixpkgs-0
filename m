From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge haskell-updates into staging-next or master
Date: Wed, 27 Aug 2025 19:00:49 +0000
Message-ID: <427145.c3229409382@nixpkgs.nixlore.dev>
In-Reply-To: <427145@nixpkgs.nixlore.dev>
References: <427145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427145#issuecomment-3229409382
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I guess we should keep the number of rebuilds that are not covered by the haskell-updates job below 500.

According to https://github.com/NixOS/nixpkgs/issues/437208#issuecomment-3225673531, we should be fine up to 1k for these cases. It's not like we're merging haskell-updates daily.

> One way to implement this would be to have two different release files configured for the same branch and always trigger the builds manually.

Does that mean the release-haskell jobset would be built automatically, and the release one would be triggered manually? Or do you mean to trigger both of them manually?
