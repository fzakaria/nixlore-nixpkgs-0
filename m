From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Wed, 10 Dec 2025 11:33:52 +0000
Message-ID: <469437.rc2606305675@nixpkgs.nixlore.dev>
In-Reply-To: <469437.patch.d925565179c8@nixpkgs.nixlore.dev>
References: <469437@nixpkgs.nixlore.dev> <469437.patch.d925565179c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469437#discussion_r2606305675
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh

Can you also in pnpm use tar? there is a lot of benefits like storage and network traffic that was mentioned that wanted to be done by @getchoo here: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r1929997815
