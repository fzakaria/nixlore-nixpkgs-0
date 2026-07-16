From: "caass" <caass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-cli: test lua and server features are enabled by default
Date: Thu, 16 Jul 2026 03:23:20 +0000
Message-ID: <540913.c4987832478@nixpkgs.nixlore.dev>
In-Reply-To: <540913@nixpkgs.nixlore.dev>
References: <540913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540913#issuecomment-4987832478
X-GitHub-Login: caass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM overall after some of the suggested style changes. Would be nice to have a runtime test to capture a regression on expected features.

> I agree that an `installCheckPhase` assertion would be valuable if we want to ensure these features are always available

I added a `postInstall` check because it looked like the `installCheckPhase` wasn't forwarded for haskell packages? But I'm happy to change that if folks want :)
