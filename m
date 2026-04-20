From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_20: mark as insecure
Date: Mon, 20 Apr 2026 16:57:44 +0000
Message-ID: <511784.rc3112335668@nixpkgs.nixlore.dev>
In-Reply-To: <511784.patch.ca4100c3c01e@nixpkgs.nixlore.dev>
References: <511784@nixpkgs.nixlore.dev> <511784.patch.ca4100c3c01e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511784#discussion_r3112335668
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -359,7 +359,7 @@ It is highly recommended to use a pinned version of pnpm (i.e., `pnpm_9` or `pnp
>  +let
>  +  # Optionally override pnpm to use a custom nodejs version
>  +  # Make sure that the same nodejs version is referenced in nativeBuildInputs
> -+  # pnpm = pnpm_10.override { nodejs = nodejs_20; };
> ++  # pnpm = pnpm_10.override { nodejs = nodejs-slim_22; };

why slim here?
