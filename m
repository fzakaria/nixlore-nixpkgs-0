From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/nix-prefetch-git/common-updater-scripts: escape values going into sed scripts
Date: Thu, 10 Dec 2026 06:45:43 +0000
Message-ID: <599855.c7577766041@nixpkgs.nixlore.dev>
In-Reply-To: <599855@nixpkgs.nixlore.dev>
References: <599855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599855#issuecomment-7577766041
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh I hate this. `sed` is just not the right tool for this sort of job, for exactly this reason.

Yeah I hate this too. I went with that because that seemed the least invasive change for something we need to backport.

> But perfect is the enemy of good. I'll add this to my stack to review.

Thanks! 💚
