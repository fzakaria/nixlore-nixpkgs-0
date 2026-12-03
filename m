From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cyclopts: 5.5.3 -> 5.6.0
Date: Thu, 03 Dec 2026 19:06:48 +0000
Message-ID: <596495.c7389170775@nixpkgs.nixlore.dev>
In-Reply-To: <596495@nixpkgs.nixlore.dev>
References: <596495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596495#issuecomment-7389170775
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I had no time today to look into this, just noticed that the build was failing for me at this commit and passing at the parent commit. It can easily be that my Mac is contaminated in some way that leaks some impurity into the build process…

And I found it odd that at least judging be the assertions, it doesn't seem like timing sensitive tests are the cause.
