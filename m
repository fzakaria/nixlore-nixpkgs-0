From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Contracts rfc functions
Date: Mon, 02 Feb 2026 17:39:38 +0000
Message-ID: <485453.rc2755513677@nixpkgs.nixlore.dev>
In-Reply-To: <485453.patch.3fb7107833d5@nixpkgs.nixlore.dev>
References: <485453@nixpkgs.nixlore.dev> <485453.patch.3fb7107833d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453#discussion_r2755513677
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/testing/hardcoded-secret.nix b/nixos/modules/testing/hardcoded-secret.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +                Define either `content` or `source`.
> +              '';
> +
> +              type = submodule {
> +                options = {
> +                  content = mkOption {
> +                    type = nullOr str;

just noticed this looks different from the original.
without having checked the content too much yet, could you comment on this difference maybe?
like, is there a reason this would work here yet not in the original?
