From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.openusd: 25.05.01 -> 25.08"
Date: Wed, 20 Aug 2025 16:56:08 +0000
Message-ID: <435178.c3207270041@nixpkgs.nixlore.dev>
In-Reply-To: <435178@nixpkgs.nixlore.dev>
References: <435178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435178#issuecomment-3207270041
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to swap the first patch for https://github.com/PixarAnimationStudios/OpenUSD/pull/2313 which makes it apply cleanly but then ran into some build error. Since it's currently broken a revert is the best alternative we have until someone puts in the work to figure out that build failure.
