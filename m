From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [26.05] matrix-continuwuity: mark as insecure, matrix-continuwuity_latest: init at 26.9.1
Date: Mon, 28 Sep 2026 14:01:38 +0000
Message-ID: <567772.c5871472970@nixpkgs.nixlore.dev>
In-Reply-To: <567772@nixpkgs.nixlore.dev>
References: <567772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567772#issuecomment-5871472970
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting everything moving forward sounds like the right plan. We can't guarantee stability for every package. I've had to backport a couple breaking changes already this cycle because of the non-stop security vulnerabilities.

Whether we revert this and drop _latest, or just let that change happen for 26.11, is probably best decided by the maintainers of this package.
