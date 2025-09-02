From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nextpnr
Date: Tue, 02 Sep 2025 18:43:02 +0000
Message-ID: <439087.c3246417761@nixpkgs.nixlore.dev>
In-Reply-To: <439087@nixpkgs.nixlore.dev>
References: <439087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439087#issuecomment-3246417761
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'd favor reverting.

Also, just a wild opinion, and I am not sure if there's any stated policy regarding this, but for me, it would make sense to treat dependent packages in nixpkgs as first-class citizens and hold back updates, or at least add a package override to keep the old version if the updated package causes failures down the line.
