From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: 2026.5.0 -> 2026.6.0, migrated to finalAttrs
Date: Sun, 28 Jun 2026 16:26:05 +0000
Message-ID: <535399.c4826697283@nixpkgs.nixlore.dev>
In-Reply-To: <535399@nixpkgs.nixlore.dev>
References: <535399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535399#issuecomment-4826697283
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > The patch confirmed didn't work, sadly.
> > 
> > 
> > In which sense? It doesn't apply or the app doesn't work with it applied? Did it apply when you vendored the patch?
> 
> My vendored patch didn't apply ( probably due to caching ) despite being included, and I was under the impression it worked, now with fetchpatch, results in this:
> [...]

How about bumping to `2026.6.0-unstable-2026-06-26` at `30f00bea29f6b93fde5cd69677dcbddf00426da2` instead (latest `master` commit at time of writing), or to `2ebc5ef999384c365500742cd9e5372fb9543beb` (commit which adds the electron version bump, also on `master`)? 

Personally I value getting rid of `electron_39` quite highly - more than picking a released version in this instance.
