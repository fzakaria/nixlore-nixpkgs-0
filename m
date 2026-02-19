From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cygwin-dll-link: improvements from testing on native cygwin
Date: Thu, 19 Feb 2026 13:40:24 +0000
Message-ID: <476301.c3927383963@nixpkgs.nixlore.dev>
In-Reply-To: <476301@nixpkgs.nixlore.dev>
References: <476301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476301#issuecomment-3927383963
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As long as we have symlinks in `$lib/bin`, isn't that still true?

As we discussed on matrix, I feel like there's no purpose for having cyg*.dll in /lib, since they aren't used in -L, and this would require duplicating all the dependency links.
