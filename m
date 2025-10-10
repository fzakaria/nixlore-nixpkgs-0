From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Build Failures with CMake 4
Date: Fri, 10 Oct 2025 13:01:41 +0000
Message-ID: <445447.c3389963278@nixpkgs.nixlore.dev>
In-Reply-To: <445447@nixpkgs.nixlore.dev>
References: <445447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3389963278
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the people who introduce (needless) breaking changes seem to expect others to fix the fallout.

I think this depends on the situation. Sometimes breakages can be easily avoided or changes can be constructed in a way that they reduce breakage but in this situation I think the best possible option was done here.

Also adding cmake_3 is IMO absolutely not worth it. The wast minority of projects just needs to bump their minimum cmake version without further changes. This is pretty easy to do and just a one line change. This is essentially equal in effort to pinning an older cmake version but at the same time brings us forward as a project in whole.

Also I want to note that for such core packages as eg cmake almost any change can cause breakages somewhere in the tree. If we want some people to maintain those packages, we should give them the favor of the doubt that they tried there best and some leaf packages just need to adjust. It is unreasonable that every breakage can be caught beforehand.

And, yeah, having so many breakages sucks but on the bright side maybe we find a handful of new maintainers who maintain just a few packages that beforehand had none and maybe we also find some unmaintained packages which can be dropped.
