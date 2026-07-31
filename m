From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadbeefPlugins.musical-spectrum: fix verison
Date: Fri, 31 Jul 2026 00:27:12 +0000
Message-ID: <546914.r4824332907@nixpkgs.nixlore.dev>
In-Reply-To: <546914@nixpkgs.nixlore.dev>
References: <546914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546914#pullrequestreview-4824332907
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Since this is a rebuild anyway, it might make sense to also:
- set `__structuredAttrs` & `strictDeps` to true
- get rid of `NIX_CFLAGS_COMPILE` (https://github.com/NixOS/nixpkgs/issues/79303)

But that it is not blocking.

Reviewed-by: SandaruKasa <SandaruKasa@users.noreply.github.com>
