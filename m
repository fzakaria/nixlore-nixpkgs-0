From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] jextract: fix build on Darwin
Date: Mon, 01 Jun 2026 03:11:53 +0000
Message-ID: <526581.c4589243386@nixpkgs.nixlore.dev>
In-Reply-To: <526581@nixpkgs.nixlore.dev>
References: <526581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526581#issuecomment-4589243386
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Gradle could not start your build.
> > Could not create service of type FileLockContentionHandler using BasicGlobalScopeServices.createFileLockContentionHandler().
>    > java.net.SocketException: Operation not permitted
> ```


Is it happening with other Gradle builds? Non-gradle Darwin builds?
