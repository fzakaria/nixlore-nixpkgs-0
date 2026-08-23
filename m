From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: make package more configurable
Date: Sun, 23 Aug 2026 03:24:21 +0000
Message-ID: <553430.c5383988348@nixpkgs.nixlore.dev>
In-Reply-To: <553430@nixpkgs.nixlore.dev>
References: <553430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553430#issuecomment-5383988348
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nonetheless, I consider @aanderse taking this on and you dropping it a good solution.

@Ericson2314 Personally I do think it's good for packages to be platform portable to the extent that's reasonable (and just to be very clear, that's a different thing from *services* being portable), but it's worth noting the maintenance overhead, e.g. the high potential for users to break their NixOS systems by turning these knobs and report that as bugs. There's no policy that packages must be portable, so if a maintainer says they don't want to maintain that, it doesn't seem right to me that they should be told to drop the package.

I think this PR is pretty much fine. I do wish we had better designs for this sort of thing; i.e. some way to more strongly indicate the OS-level foundations that everything is being built for. But in the absence of that, it seems fine. That's no reason to subvert or coerce the standard maintainer authority though.
