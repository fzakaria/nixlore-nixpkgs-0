From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] pnpm_10: 10.15.1 -> 10.17.0
Date: Wed, 01 Oct 2025 21:46:52 +0000
Message-ID: <444699.c3358274042@nixpkgs.nixlore.dev>
In-Reply-To: <444699@nixpkgs.nixlore.dev>
References: <444699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444699#issuecomment-3358274042
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This contains a breaking change for people using `pnpm prune`, these have been fixed in nixpkgs and could be also backported. However out of tree packages are not guaranteed to keep working, although I don't think it would affect many of those. Overall it's probably not worth the backport, and the new release is getting closer.
