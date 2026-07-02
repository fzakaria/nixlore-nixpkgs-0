From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] node-red: 4.1.8 -> 5.0.1
Date: Thu, 02 Jul 2026 20:06:55 +0000
Message-ID: <530752.c4870046886@nixpkgs.nixlore.dev>
In-Reply-To: <530752@nixpkgs.nixlore.dev>
References: <530752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530752#issuecomment-4870046886
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's probably safe as-is. Looking at the release notes, the only breaking change was a bump in their docker container to nodejs 24 which we're already using since nodejs isn't pinned.
