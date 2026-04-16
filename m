From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Don't stabilize fetchpatch GitHub compare URLs, mostly revert #509752
Date: Thu, 16 Apr 2026 06:06:09 +0000
Message-ID: <510147.c4257722765@nixpkgs.nixlore.dev>
In-Reply-To: <510147@nixpkgs.nixlore.dev>
References: <510147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510147#issuecomment-4257722765
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unmarking this as draft because this is just the partial revert and should be mergable as is.

`fetchpatch2` usages with GitHub `compare/` probably needs some other fix but it will be independent from this
