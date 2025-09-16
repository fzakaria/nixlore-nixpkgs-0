From: "parthiv-krishna" <parthiv-krishna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] homepage-dashboard: add unixtools.ping to PATH
Date: Tue, 16 Sep 2025 07:09:54 +0000
Message-ID: <442572.c3296092171@nixpkgs.nixlore.dev>
In-Reply-To: <442572@nixpkgs.nixlore.dev>
References: <442572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442572#issuecomment-3296092171
X-GitHub-Login: parthiv-krishna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding to the PATH via the package wrapper seems to work. I am guessing the preferred approach here will be to force-push a clean branch with just the commit editing the package?

I also poked around the `homepage-dashboard` docs and it seems like `ping` is the only external host command that's needed. If more are added in the future, we can add them to the PATH via the package.
