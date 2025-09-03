From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresqlPackages.documentdb{,_distributed}: init at 0.108-0-unstable-2025-08-27
Date: Wed, 03 Sep 2025 15:21:46 +0000
Message-ID: <436566.c3249710019@nixpkgs.nixlore.dev>
In-Reply-To: <436566@nixpkgs.nixlore.dev>
References: <436566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436566#issuecomment-3249710019
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropped the required dependency stuff. All good points.
The separate PR can also implement the suggested `shared_preload_libraries` stuff too.

I'm interested on thoughts on the `_distributed` copy too. I was aiming to avoid rebuilding the same thing and would be more important after the required dependency stuff.

I also need to package the rust gateway/proxy that exposes the mongo compatible API. That can go in a separate PR if we want.

(And there's the ferretdb fork of documentdb pg extension which we'll want for the time being with ferretdb v2 we can do with an overrideAttrs.)
