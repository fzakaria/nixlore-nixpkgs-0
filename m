From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polars: 1.42.1 -> 2.1.0, use mold linker
Date: Sat, 07 Nov 2026 14:45:22 +0000
Message-ID: <582022.c6708392060@nixpkgs.nixlore.dev>
In-Reply-To: <582022@nixpkgs.nixlore.dev>
References: <582022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582022#issuecomment-6708392060
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont think its necessarily a bad idea to use mold even though the gains might be modest.
Polars 2.0 is a breaking change though, we should wait for the end of the changefreeze before merging this.
