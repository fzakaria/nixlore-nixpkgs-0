From: "zweiler1" <zweiler1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add flint lang packages
Date: Wed, 17 Jun 2026 18:06:35 +0000
Message-ID: <530494.c4733781765@nixpkgs.nixlore.dev>
In-Reply-To: <530494@nixpkgs.nixlore.dev>
References: <530494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530494#issuecomment-4733781765
X-GitHub-Login: zweiler1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will have the `0.4.0` release in one or two weeks. Since this package now requires changes to the `build.zig` and thus the `flintc` project, it may should only be released alongside the `0.4.0` release, and I will sort all things out until that release. The alternative would be to build against a different hash than the release tag (`0.3.5-core`) but I think that wouldn't be as good.
