From: "Himura2la" <Himura2la@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coin3d: add required library dependencies (GLU, FreeType, and Fontconfig)
Date: Fri, 06 Nov 2026 07:32:14 +0000
Message-ID: <580217.c6679707172@nixpkgs.nixlore.dev>
In-Reply-To: <580217@nixpkgs.nixlore.dev>
References: <580217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580217#issuecomment-6679707172
X-GitHub-Login: Himura2la
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acuteaangle maybe you can take a look? 🥺
I'm totally a human and I found a real bug in FreeCAD that disrupts my work on a BIM project. The "стеклоблок" word is simply invisible on a Drawing, so I can place it only if I add some other characters, and then remove it after positioning (it's fine on a TechDrawing sheet, but it's not editable there).

OF COURSE, I used LLM to research and fix it, how could it be otherwise in 2026? I'm not a C/C++ developer, so I'm not familiar with this magical world of `.so` files, but I know general concepts, and I clearly understand what I contribute.

I spent my free time to fix the bug in an easy way, then I spent my time to follow the maintainer's comments, and it's kinda toxic to get slop accusations and ghosting. Meanwhile my laptop spent an enormous amount of time overnight to build the package many times for `nixpkgs-review` and `passthru.tests` and manual testing for two different fixing strategies (because you require local runs of `nixpkgs-review` and `passthru.tests` for some reason, which may totally be run in Actions with caching).

Maybe this bug won't even exist if nixpkgs maintainers adopt more AI to reconstruct real dependencies
