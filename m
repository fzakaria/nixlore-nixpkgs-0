From: "suorcd" <suorcd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angie: skip nginx cross-compilation patches
Date: Fri, 16 Oct 2026 22:03:09 +0000
Message-ID: <558139.c6225559546@nixpkgs.nixlore.dev>
In-Reply-To: <558139@nixpkgs.nixlore.dev>
References: <558139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558139#issuecomment-6225559546
X-GitHub-Login: suorcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Rebased onto current master, because the 1.12.4 bump moved the line I insert above.
Your `canExecute` default is in, so the OpenWrt patches now apply only under
`nginx_cross_aarch64`, and both `pkgsStatic.angie` and `pkgsStatic.nginx` build.
Could you take it?
