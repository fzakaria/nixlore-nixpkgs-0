From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prisma, prisma-engines: 6.19.0 -> 7.0.1
Date: Fri, 19 Dec 2025 15:04:44 +0000
Message-ID: <472380.rc2635382437@nixpkgs.nixlore.dev>
In-Reply-To: <472380.patch.91ad6aff9548@nixpkgs.nixlore.dev>
References: <472380@nixpkgs.nixlore.dev> <472380.patch.91ad6aff9548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472380#discussion_r2635382437
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prisma-engines_7/setup-hook.sh b/pkgs/by-name/pr/prisma-engines_7/setup-hook.sh
> @@ -0,0 +1,2 @@
> +export PRISMA_SCHEMA_ENGINE_BINARY="@out@/bin/schema-engine"
> +export PRISMA_FMT_BINARY="@out@/bin/prisma-fmt"

```suggestion
```
