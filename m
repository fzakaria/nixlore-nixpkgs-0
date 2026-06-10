From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dmd
Date: Wed, 10 Jun 2026 11:53:53 +0000
Message-ID: <479037.c4669877698@nixpkgs.nixlore.dev>
In-Reply-To: <479037@nixpkgs.nixlore.dev>
References: <479037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479037#issuecomment-4669877698
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No patch that we're using at dlang.nix and not here looks like it's it. Likely it's something that'll surface when we update our flake there. I'm going to do just that, or at least try, so hopefully I'll uncover the issue blocking #479273 and/or an alternative fix.
