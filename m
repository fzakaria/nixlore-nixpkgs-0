From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Fri, 16 Oct 2026 16:49:23 +0000
Message-ID: <573955.c6220361121@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6220361121
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I forgot that I wrote the `hello-world` test _in_ Nixpkgs earlier this year too…
> 
> ```
> Cannot resolve C library function
> Library: DLL" libsqlite3.so.0"
> ...
> ```
> 
> Will try again with `pkgs.factor-lang.tests.hello-world`

`hello-world` is missing `sqlite` in `extraLibs`, as it is not part of the default set of libraries.
