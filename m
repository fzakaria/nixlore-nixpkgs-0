From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.rextendr: fix missing cargo
Date: Fri, 08 Aug 2025 04:20:54 +0000
Message-ID: <430012.c3166520502@nixpkgs.nixlore.dev>
In-Reply-To: <430012@nixpkgs.nixlore.dev>
References: <430012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430012#issuecomment-3166520502
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing seems to work after pushing new changes. The closure size of cargo is about 1.5G, mostly due to rustc. This package is for development only, no need to add it in Imports/Depends. so that makes it a bit less of an issue, I think.
