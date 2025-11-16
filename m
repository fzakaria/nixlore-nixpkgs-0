From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] R: 4.5.1 -> 4.5.2; rPackages: CRAN and BioC update
Date: Sun, 16 Nov 2025 22:26:06 +0000
Message-ID: <457385.c3539425928@nixpkgs.nixlore.dev>
In-Reply-To: <457385@nixpkgs.nixlore.dev>
References: <457385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457385#issuecomment-3539425928
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the package tree is good enough. All the easy fixes are done. Are you planning to fix the pname-version issue?

I think we should just merge as is before branch-off, none of this PR is a breaking change I believe.
Edit: maybe this isn't true, though CRAN/BioC are managed so that they aren't breaking, dependencies outside the tree could still be
