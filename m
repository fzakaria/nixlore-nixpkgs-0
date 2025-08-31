From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: satisfactorymodmanager
Date: Sun, 31 Aug 2025 14:01:54 +0000
Message-ID: <437439.c3240167060@nixpkgs.nixlore.dev>
In-Reply-To: <437439@nixpkgs.nixlore.dev>
References: <437439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437439#issuecomment-3240167060
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even if the package is niche I am still a maintainer that tries to have 0 build failures to their name. I'll try to do some digging Surely we can do better than a brute-force bisect. (Though thanks for taking the initiative)

I appreciate your effort. Sorry if it sounded otherwise. 

I've tried fixing this error without bisecting, but it is too obscure. All updated dependencies were bumped by a semver minor version. I cannot even find anything related using nix-diff
