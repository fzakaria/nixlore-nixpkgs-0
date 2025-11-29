From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresqlPackages.postgis: cannot upgrade from older versions
Date: Sat, 29 Nov 2025 20:10:39 +0000
Message-ID: <466292.c3591910337@nixpkgs.nixlore.dev>
In-Reply-To: <466292@nixpkgs.nixlore.dev>
References: <466292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466292#issuecomment-3591910337
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's even more suprising, because [this is enable by default in postgis](https://github.com/postgis/postgis/blob/master/configure.ac).

If I'm not mistaken, this has been introduced in dfde9c83bce9e6c2bc903dfc1bca3bf93b3f52de. @marsam, do you remember why this was added at the time?

I'd vote to remove that flag from the build, without more info.
