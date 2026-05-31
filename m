From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse2: fix aarch64 patch hash
Date: Sun, 31 May 2026 17:28:38 +0000
Message-ID: <526429.c4587492922@nixpkgs.nixlore.dev>
In-Reply-To: <526429@nixpkgs.nixlore.dev>
References: <526429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526429#issuecomment-4587492922
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it seems the hash was converted to SRI format

Don't you mean that it was fetched with nix-prefetch-url, without fetchpatch post-processing?
