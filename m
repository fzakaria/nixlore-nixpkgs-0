From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw3-minecraft: switch to LWJGL-CI/glfw
Date: Tue, 20 Oct 2026 11:02:06 +0000
Message-ID: <509002.c6289389562@nixpkgs.nixlore.dev>
In-Reply-To: <509002@nixpkgs.nixlore.dev>
References: <509002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509002#issuecomment-6289389562
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vendoring will not solve the licensing issue. We should create an issue upstream to get this clarified.

Vendoring patches should always be the last resort, as it will always inflate the nixpkgs tarball while they are vendored and be in the Git history permanently. At the scale of nixpkgs it is therefore good to avoid this where possible.

Note that Hydra will also cache fetched patches "forever" so even if the upstream source disappeared, we would still be able to build this in the near future.
