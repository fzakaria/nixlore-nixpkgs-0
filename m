From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lean4: pin cmake deps via cmake-content.json; add updateScript
Date: Thu, 02 Jul 2026 13:17:45 +0000
Message-ID: <537536.c4866141399@nixpkgs.nixlore.dev>
In-Reply-To: <537536@nixpkgs.nixlore.dev>
References: <537536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537536#issuecomment-4866141399
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR!

I'm not a CMake expert (or a maintainer) so I can't judge the quality of `buildCMakePackage` (which seems to be the main contribution of this PR) and wonder if lean4 maintainers is the right target audience here. I see plenty of references to lean in buildCMakePackage which makes it look pretty lean specific. Can you show that the new buildCMakePackage is capable of packaging other packages than lean4?
