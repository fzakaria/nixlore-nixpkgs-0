From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: move back to a compiled build
Date: Fri, 23 Jan 2026 05:44:37 +0000
Message-ID: <479617.c3788414002@nixpkgs.nixlore.dev>
In-Reply-To: <479617@nixpkgs.nixlore.dev>
References: <479617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479617#issuecomment-3788414002
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We switched to installing all node modules because opencode-desktop (see #479132) requires that all node modules are installed.

I’m a bit puzzled about this error. I assume that `opencode.node_modules` isn’t the largest output in nixpkgs. So, what’s the exact problem? Are there too many files? Understanding the precise issue could help us avoid this problem. So, I’d be grateful if someone knows the exact problem. (I’ll still be investigating on my own.)
