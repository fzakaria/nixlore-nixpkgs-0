From: "Ezjfc" <Ezjfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animdustry: init at 1.2-unstable-2025-09-18
Date: Thu, 28 Aug 2025 21:37:51 +0000
Message-ID: <436806.c3235014086@nixpkgs.nixlore.dev>
In-Reply-To: <436806@nixpkgs.nixlore.dev>
References: <436806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436806#issuecomment-3235014086
X-GitHub-Login: Ezjfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 @normalcea Hi, although it was stated in the release that the game received its final version, there are still several fixes and improvements, like how @RossSmyth said, such as ["Fau update (major performance fix)"(https://github.com/Anuken/animdustry/commit/6c65e53edf08267865e7d4afced9cfd43dc8dce3)] and [support for Nim 2](https://github.com/Anuken/animdustry/commit/46802f3f4db126c69b582a88f962f68b36a73902). Moreover, the game framework `fau` is still being [updated constantly](https://github.com/Anuken/fau/commits/master/).

However, as those commits were not tagged, instead of selecting the latest commit as @RossSmyth's idea. I would rather register an init stable version (`1.2`) into Nixpkgs before other unstable ones (for example, `1.2-unstable-30-07-2024`). Especially when the author did not publish a precompiled Linux binary for that release:
> no linux build because you can probably build it yourself and I don't want to set up a container right now
