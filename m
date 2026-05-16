From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: fix strictDeps regressions surfaced by GNOME ISO build
Date: Sat, 16 May 2026 23:32:11 +0000
Message-ID: <517385.c4468529154@nixpkgs.nixlore.dev>
In-Reply-To: <517385@nixpkgs.nixlore.dev>
References: <517385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517385#issuecomment-4468529154
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just fwiw since it's marked out of scope, but the xdg-utils issue was likely due to trouble with a bump to the file package that caused trouble with magic. i gather resolved by:
- #517316
