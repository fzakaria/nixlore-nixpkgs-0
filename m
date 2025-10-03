From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.anyio (with gccarch-znver4)
Date: Fri, 03 Oct 2025 10:37:17 +0000
Message-ID: <448125.c3365207418@nixpkgs.nixlore.dev>
In-Reply-To: <448125@nixpkgs.nixlore.dev>
References: <448125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448125#issuecomment-3365207418
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a race condition in anyio. Does this reproduce?
