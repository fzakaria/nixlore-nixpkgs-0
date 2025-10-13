From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: disable python on different cpu bits
Date: Mon, 13 Oct 2025 09:21:31 +0000
Message-ID: <451600.c3396598561@nixpkgs.nixlore.dev>
In-Reply-To: <451600@nixpkgs.nixlore.dev>
References: <451600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451600#issuecomment-3396598561
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course it is questionable how much sense audit on armv7l makes - the syscall table for that platform is non-functional i believe. It may make sense to remove audit from downstream dependents on platforms where audit doesn't really work, but fixing the build is still a good idea
