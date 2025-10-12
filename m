From: "timka" <timka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tinycc, cdimgtools, docutils and other packages using fetchFromRepoOrCz cannot download sources from the UK
Date: Sun, 12 Oct 2025 05:31:02 +0000
Message-ID: <444342.c3393949739@nixpkgs.nixlore.dev>
In-Reply-To: <444342@nixpkgs.nixlore.dev>
References: <444342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444342#issuecomment-3393949739
X-GitHub-Login: timka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The best option may be using `fetchurl` with an archive.org url, but not sure how good of an idea it is. It's the best one I've got, though.

As of my experience, web.archive.org may reply something like 'unavailable in your region' for some particular URLs. But If you go through VPN/proxy it works. That is, they sort of handle takedown requests.
