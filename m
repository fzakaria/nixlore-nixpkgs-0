From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vite-plus: init at 1.1.0
Date: Mon, 22 Jun 2026 02:02:57 +0000
Message-ID: <533925.rc3449449232@nixpkgs.nixlore.dev>
In-Reply-To: <533925.patch.a24a5642df26@nixpkgs.nixlore.dev>
References: <533925@nixpkgs.nixlore.dev> <533925.patch.a24a5642df26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533925#discussion_r3449449232
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vite-plus/npm/package-lock.json b/pkgs/by-name/vi/vite-plus/npm/package-lock.json

Please use `fetchPnpmDeps` with upstream's [`pnpm-lock.yaml`](https://github.com/voidzero-dev/vite-plus/blob/main/pnpm-lock.yaml) instead.
