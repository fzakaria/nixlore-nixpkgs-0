From: "iv-nn" <iv-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bookorbit: 3.2.0 -> 3.4.0
Date: Thu, 15 Oct 2026 10:37:21 +0000
Message-ID: <573797.c6190104152@nixpkgs.nixlore.dev>
In-Reply-To: <573797@nixpkgs.nixlore.dev>
References: <573797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573797#issuecomment-6190104152
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried another route, bumping `@swc/core` to 1.16.17 and setting `SWC_NATIVE_BINDING_CACHE_SKIP_SECURITY_CHECK`. It works but it requires using `sed` on `pnpm-lock.yaml` so it's not cleaner.
