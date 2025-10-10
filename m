From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Build Failures with CMake 4
Date: Fri, 10 Oct 2025 07:03:58 +0000
Message-ID: <445447.c3388566355@nixpkgs.nixlore.dev>
In-Reply-To: <445447@nixpkgs.nixlore.dev>
References: <445447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3388566355
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hope the newly-formed nixpkgs core team is looking at this. The change was made to `staging` in May; it shouldn't be unreasonable to expect that downstream breakage is fixed there before breaking 100+ packages in `master` five months later.

No, the PR was merged on September 19th.

Even if it *was* merged in May, the whole idea of "I expect that others fix the packages that I rely on" *is* unreasonable. This is a community project. You can't ask for free work by others. It is the practical reality, that these kinds of changes **can not be done without breakage**.

If you're unhappy about the situation:
- Fix stuff and/or
- work on (better) notifications for broken packages.

Complaining about the situation will only do *one* thing: It will burn out those actually doing the important work.
