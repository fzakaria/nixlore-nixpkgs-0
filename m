From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 11.0.3 -> 12.0.0
Date: Thu, 17 Jul 2025 22:59:33 +0000
Message-ID: <426131.c3085765869@nixpkgs.nixlore.dev>
In-Reply-To: <426131@nixpkgs.nixlore.dev>
References: <426131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426131#issuecomment-3085765869
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @adamcstephens Should this be backported despite the breaking changes? 11.x.x still gets security updates until July 2026 per the release notes...

Yes, we have separate forgejo-lts (default in module) and forgejo packages for precisely this reason. We consider the non LTS acceptable for backport, even with breaking changes. Users who aren't comfortable with that should stay on LTS.
