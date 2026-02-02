From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Contracts rfc functions
Date: Mon, 02 Feb 2026 19:46:59 +0000
Message-ID: <485453.rc2755924202@nixpkgs.nixlore.dev>
In-Reply-To: <485453.rc2755513677@nixpkgs.nixlore.dev>
References: <485453@nixpkgs.nixlore.dev> <485453.rc2755513677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453#discussion_r2755924202
X-GitHub-Login: ibizaman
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

Ah I think that's because in the previous PR, I stripped down the module to avoid adding unnecessary details. I just forgot to do it here 😅
