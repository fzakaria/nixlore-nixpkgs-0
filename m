From: "rohan-datar" <rohan-datar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openldap
Date: Sat, 06 Sep 2025 06:35:38 +0000
Message-ID: <440594.c3261334338@nixpkgs.nixlore.dev>
In-Reply-To: <440594@nixpkgs.nixlore.dev>
References: <440594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440594#issuecomment-3261334338
X-GitHub-Login: rohan-datar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to successfully build on nixpkgs-unstable. I didn't even have to rebuild openldap since the package that's using it as a dependency was cached.
Is there something wrong with the cache for nixos-unstable?
