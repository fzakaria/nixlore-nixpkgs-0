From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prisma, prisma-engines: 6.19.0 -> 7.0.1
Date: Fri, 19 Dec 2025 15:09:13 +0000
Message-ID: <472380.rc2635395557@nixpkgs.nixlore.dev>
In-Reply-To: <472380.rc2635382437@nixpkgs.nixlore.dev>
References: <472380@nixpkgs.nixlore.dev> <472380.rc2635382437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472380#discussion_r2635395557
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prisma-engines_7/setup-hook.sh b/pkgs/by-name/pr/prisma-engines_7/setup-hook.sh
> @@ -0,0 +1,2 @@
> +export PRISMA_SCHEMA_ENGINE_BINARY="@out@/bin/schema-engine"
> +export PRISMA_FMT_BINARY="@out@/bin/prisma-fmt"

Fixed in https://github.com/NixOS/nixpkgs/pull/472380/commits/91ad6aff95484cffede2dd90b7f2a02e0099e05f
