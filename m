From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libuv: enable strictDeps, enable structuredAttrs, clean up
Date: Fri, 14 Aug 2026 13:43:14 +0000
Message-ID: <551857.c5293997249@nixpkgs.nixlore.dev>
In-Reply-To: <551857@nixpkgs.nixlore.dev>
References: <551857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551857#issuecomment-5293997249
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without cherry-picking this PR, only toggling `enableParallelBuilding` and/or `doCheck` (!) on master changes the resulting CA hash as well.
