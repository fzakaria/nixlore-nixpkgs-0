From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrangler: 4.62.0 -> 4.90.0
Date: Thu, 07 May 2026 14:07:33 +0000
Message-ID: <511684.rc3202040485@nixpkgs.nixlore.dev>
In-Reply-To: <511684.rc3202037713@nixpkgs.nixlore.dev>
References: <511684@nixpkgs.nixlore.dev> <511684.rc3202037713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511684#discussion_r3202040485
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
> @@ -4,7 +4,7 @@
>    fetchFromGitHub,
>    makeWrapper,
>    nodejs,
> -  pnpm_9,
> +  pnpm,

as per https://github.com/NixOS/nixpkgs/pull/505103 pnpm should not be used without version
