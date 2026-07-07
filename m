From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: add more dependencies to default enclosure
Date: Tue, 07 Jul 2026 03:24:53 +0000
Message-ID: <539133.c4899816626@nixpkgs.nixlore.dev>
In-Reply-To: <539133@nixpkgs.nixlore.dev>
References: <539133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539133#issuecomment-4899816626
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keeping this as draft for now because podman-compose results in 1GB+ bloating of the closure on Darwin due to a bug in python derivation that unnecessarily pulls apple-sdk and LLVM into all python dependent derivation closures. Will fix it first then consider marking the PR as ready.
