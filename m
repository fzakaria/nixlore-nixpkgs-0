From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: gate libcpuid/libseccomp to what was linked
Date: Tue, 21 Jul 2026 18:28:26 +0000
Message-ID: <539280.rc3624712331@nixpkgs.nixlore.dev>
In-Reply-To: <539280.rc3624595601@nixpkgs.nixlore.dev>
References: <539280@nixpkgs.nixlore.dev> <539280.rc3624595601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539280#discussion_r3624712331
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -226,6 +227,10 @@ lib.makeExtensible (
>            inherit src;
>            hash = "sha256-a5XtutX+NS4wOqxeqbscWZMs99teKick5+cQfbCRGxQ=";
>          };
> +
> +        patches = [
> +          ./gate-pkgconfig-optional-deps-2.95.patch

I will ask you some time so I collect feedback with the team. Ideally, we wouldn't want to let this patch be maintained downstream for no good reason. This patch being AI generated and impossible to upstream as-is is a good reason for now. But this shouldn't remain like this.
