From: "TheColorman" <TheColorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] speed-cloudflare-cli: 2.0.3-unstable-2024-05-15 -> 2.0.3-unstable-2025-07-31
Date: Mon, 25 May 2026 16:44:42 +0000
Message-ID: <515616.c4535793254@nixpkgs.nixlore.dev>
In-Reply-To: <515616@nixpkgs.nixlore.dev>
References: <515616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515616#issuecomment-4535793254
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does this work? i'd expect more node_modules given that package lock

The package only has `devDependencies` for linting, formatting and testing etc. No runtime dependencies.
