From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-25.05] Python supabase
Date: Sat, 09 Aug 2025 17:17:11 +0000
Message-ID: <429864.c3171945380@nixpkgs.nixlore.dev>
In-Reply-To: <429864@nixpkgs.nixlore.dev>
References: <429864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429864#issuecomment-3171945380
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I'm clueless as to why it is happening on the backport (probably something that has changed between stable and unstable related to the callPackageWith function)

The reason is simply that #419934 wasn't backported, yet.
