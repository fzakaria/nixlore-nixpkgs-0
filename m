From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: document pkgs.callPackage and friends
Date: Sat, 10 Oct 2026 14:00:22 +0000
Message-ID: <506597.r5479085873@nixpkgs.nixlore.dev>
In-Reply-To: <506597@nixpkgs.nixlore.dev>
References: <506597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506597#pullrequestreview-5479085873
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking this effort :rocket: , this documentation is quite hard to get right.

I notice we have a lot of duplication here going on. How about document the behavior once on lib.callPackageWith, and let every callPackage site say only which argument set it binds. State one sentence (copied) what it does linking to callPackageWith for details?
