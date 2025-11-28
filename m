From: "conatsera" <conatsera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcp_wrappers: 7.6.q-33 -> 7.6.q-36 and fetch patches from salsa
Date: Fri, 28 Nov 2025 21:31:21 +0000
Message-ID: <465685.c3590534940@nixpkgs.nixlore.dev>
In-Reply-To: <465685@nixpkgs.nixlore.dev>
References: <465685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465685#issuecomment-3590534940
X-GitHub-Login: conatsera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is a blocker for building the ISOs unless a user disables zfs
> 
> Not anymore I assume since https://github.com/NixOS/nixpkgs/pull/465984 was merged.

That PR hasn't backported yet, but yeah that would unblock it too. Not sure how many users of tcp_wrappers there are but I think it's still reasonable to backport this one anyways. The existing package.nix is non-functional as it is.
