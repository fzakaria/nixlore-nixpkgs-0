From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelfmark{,-frontend}: 1.2.1 -> 1.2.3
Date: Fri, 01 May 2026 18:23:11 +0000
Message-ID: <515487.c4360907810@nixpkgs.nixlore.dev>
In-Reply-To: <515487@nixpkgs.nixlore.dev>
References: <515487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515487#issuecomment-4360907810
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped to 3.14 and verified the tests now pass.

I also included a commit inlining the frontend. This is a normal pattern from my experience, and simplifies maintenance. The frontend doesn't appear to be needed outside the shelfmark package itself. I can drop this commit if preferred.
