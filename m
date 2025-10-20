From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Mon, 20 Oct 2025 19:02:50 +0000
Message-ID: <437073.c3423368980@nixpkgs.nixlore.dev>
In-Reply-To: <437073@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#issuecomment-3423368980
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I'd like to see here is an example of inline traefik plugin definitions. Since a fetcher was added, it should be relatively simple to bring it in scope and grab plugins that aren't in nixpkgs as an end user, given proper guidance on where to find the relevant values (plugin, owner, version, and how to obtain the proper hash for those who aren't familiar with fetchers)
