From: "Coda-Coda" <Coda-Coda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write{,-bin}: update, add update script, and refactor
Date: Fri, 17 Oct 2025 00:22:03 +0000
Message-ID: <437318.c3413329756@nixpkgs.nixlore.dev>
In-Reply-To: <437318@nixpkgs.nixlore.dev>
References: <437318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437318#issuecomment-3413329756
X-GitHub-Login: Coda-Coda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, some of us are [still experiencing](https://github.com/NixOS/nixpkgs/issues/416488) a segfault with the non `-bin` version, there appears to be an issue more serious than just not being able to scroll.

> > Why do we need the same package twice? Unless we have a pretty good justification, we should drop the bin variant.
> 
> I explained the reason in the PR text. There is a bug in the souce version that I did not find a way to fix. The bin package can be dropped if it is fixed.

Please don't drop the `-bin` package yet.
