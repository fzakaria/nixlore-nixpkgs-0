From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wpewebkit,webkitgtk_{6_0,4_1}: refactor to unified common.nix; add webkit WPE Port
Date: Sun, 22 Mar 2026 07:29:35 +0000
Message-ID: <501400.c4105726405@nixpkgs.nixlore.dev>
In-Reply-To: <501400@nixpkgs.nixlore.dev>
References: <501400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501400#issuecomment-4105726405
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sharing common.nix is a good idea when we can easily test that all packages that share it build. But this is not trivial with resource hogs like WebKit. Since webkitgtk is security critical dependency of major desktop environments, I would not want to block it on building (and potentially debugging) yet another WebKit instance. The two instances we have now are bad enough.

WDYT @bobby285271
