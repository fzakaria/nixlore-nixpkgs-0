From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: reject prefix/suffix with an empty path segment
Date: Tue, 06 Oct 2026 02:01:28 +0000
Message-ID: <548442.c6007792906@nixpkgs.nixlore.dev>
In-Reply-To: <548442@nixpkgs.nixlore.dev>
References: <548442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548442#issuecomment-6007792906
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This clearly needs support for explicit exceptions on the call side, in principle, the same variable can need different handling in different context, and it is not sustainable to have every niche fix to be a mass-rebuild.
