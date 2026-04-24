From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmtrust: init at 0.1.0
Date: Fri, 24 Apr 2026 17:52:42 +0000
Message-ID: <510650.rc3139437523@nixpkgs.nixlore.dev>
In-Reply-To: <510650.patch.e270fda6b02e@nixpkgs.nixlore.dev>
References: <510650@nixpkgs.nixlore.dev> <510650.patch.e270fda6b02e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510650#discussion_r3139437523
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nmtrust.nix b/nixos/modules/services/networking/nmtrust.nix
> @@ -0,0 +1,385 @@
> +# nixos/modules/services/networking/nmtrust.nix
> +#
> +# NixOS module for declarative network trust management.
> +# Pair with the nmtrust package (pkgs/by-name/nm/nmtrust/package.nix).

You shouldn't have the path comment, and I'm fairly sure you don't need the comment explaining the module either.
