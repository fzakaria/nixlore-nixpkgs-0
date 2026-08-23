From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: make package more configurable
Date: Sun, 23 Aug 2026 03:36:25 +0000
Message-ID: <553430.c5384030229@nixpkgs.nixlore.dev>
In-Reply-To: <553430@nixpkgs.nixlore.dev>
References: <553430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553430#issuecomment-5384030229
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's no policy that packages must be portable, so if a maintainer says they don't want to maintain that, it doesn't seem right to me that they should be told to drop the package.

> That's no reason to subvert or coerce the standard maintainer authority though.

Yes. And that is why I apologized to @K900. Formally, I am not "overriding" anything, and it is still within @K900's rights to (re-)close this PR. I just would consider that outcome a tragic solution to this disagreement.

Looking to to the future: I don't like deciding portability on a package-by-package basis, because the benefits from portability come from *entire closures* being portable --- single packages holdouts being non-portable prevents other packages work being portable from being nearly. This is why I would support clear Nixpkgs policies on what packages ought to do given upstream support.

> I think this PR is pretty much fine. But in the absence of that, it seems fine.

Yes, I agree. But as a bit of a portability junky myself, I am highly cognizant of the cost that many conditional flags across many packages carry. I like what @aanderse is doing --- why I am happy to run systemd myself, I think of the benefits to projects like Spectrum OS and non-Linux graphical desktop environments, two things I think are very important --- and I want projects like this to be as sustainable as possible.

> I do wish we had better designs for this sort of thing; i.e. some way to more strongly indicate the OS-level foundations that everything is being built for.

Well, in the current era we leave in, it's *much* easier to yak shave than before. The cost of convincing upstream to use stuff like Meson subprojects is still there, but actually making the patches is really easy. We absolutely should consider our ability to coordinate many upstreams cleaning up their tech-debt in ways that compound (i.e. cross-project tech debt goes away too) when considering what our policies should be, and this extends beyond portability.
