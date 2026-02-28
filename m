From: "chrisheib" <chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: coreutils
Date: Sat, 28 Feb 2026 19:51:02 +0000
Message-ID: <495290.c3977654917@nixpkgs.nixlore.dev>
In-Reply-To: <495290@nixpkgs.nixlore.dev>
References: <495290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495290#issuecomment-3977654917
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently this is documented and fixed in https://bugs.gnu.org/80477 and https://github.com/coreutils/coreutils/commit/8fab3c6d30d812cd681e51221bae27930f62615a

We probably just need to update the package.

Edit: Seems like it's not yet rolled into a core utils release, and I doubt you'll agree to target a random git commit...
