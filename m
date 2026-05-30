From: "Kruemmelspalter" <Kruemmelspalter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Sat, 30 May 2026 09:59:22 +0000
Message-ID: <509610.rc3328538832@nixpkgs.nixlore.dev>
In-Reply-To: <509610.rc3295229606@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev> <509610.rc3295229606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#discussion_r3328538832
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/autokuma.nix b/nixos/tests/autokuma.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +        autokuma = {
> +          enable = true;
> +          settings = {
> +            kuma = {
> +              url = kumaUrl;
> +              username = kumaUser;
> +              password = kumaPassword;

the option would still be available through freeform, just not explicitly as an option / documented
