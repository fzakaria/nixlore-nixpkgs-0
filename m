From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nextcloud34 & package updates
Date: Tue, 30 Jun 2026 09:15:42 +0000
Message-ID: <536719.c4841764247@nixpkgs.nixlore.dev>
In-Reply-To: <536719@nixpkgs.nixlore.dev>
References: <536719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536719#issuecomment-4841764247
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Re: [00d31a0](https://github.com/NixOS/nixpkgs/commit/00d31a0f62493efd2e73819fd2fdbd7d9a708267) the changes get rid of the errors in CI, but I don't fully appreciate:
> 
> 1. Whether this is definitely the right way to solve the problem.
> 2. That the way I have set these options also applies to nextcloud32 & nextcloud33, not just nextcloud34, which may not be desired?
> 
> Reading around the options I _think_ it's fine? (e.g. no use of `passAsFile`) Beyond ci & tests, I've built locally and clicked around, all seems fine?

This is fine. Modernization of 'old' packages, if they keep working as before, is almost always good. Enabling structured attrs gives more 'consistent' behavior inside build scripts referencing derivation attributes, so that is why it is enforced for new packages.
