From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Tue, 02 Jun 2026 16:54:23 +0000
Message-ID: <487046.rc3342965970@nixpkgs.nixlore.dev>
In-Reply-To: <487046.rc3342693548@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev> <487046.rc3342693548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#discussion_r3342965970
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/pnpm.section.md b/doc/hooks/pnpm.section.md
> @@ -0,0 +1,142 @@
> [...]
> +
> +## Variables controlling pnpmBuildHook {#pnpm-build-hook-variables}
> +
> +### pnpm Exclusive Variables {#pnpm-build-hook-exclusive-variables}
> +
> +#### `pnpmBuildScript` {#pnpm-build-hook-script}
> +
> +Controls the script ran to build the package. By default it is `build`, but it is recommended to set the name explicitly.

Yeah I think so too. I also removed the warning.
