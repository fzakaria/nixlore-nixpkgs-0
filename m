From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Fix links in module documentation
Date: Mon, 25 Aug 2025 17:56:08 +0000
Message-ID: <436820.rc2298745182@nixpkgs.nixlore.dev>
In-Reply-To: <436820.patch.970dcca69c93@nixpkgs.nixlore.dev>
References: <436820@nixpkgs.nixlore.dev> <436820.patch.970dcca69c93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436820#discussion_r2298745182
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailman.md b/nixos/modules/services/mail/mailman.md
> @@ -48,7 +48,7 @@ DNS records will also be required:
>  After this has been done and appropriate DNS records have been
>  set up, the Postorius mailing list manager and the Hyperkitty
>  archive browser will be available at
> -https://lists.example.org/. Note that this setup is not
> +`https://lists.example.org/`. Note that this setup is not

Same here. Also LGTM.
