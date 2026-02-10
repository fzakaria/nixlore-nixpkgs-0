From: "jmmv" <jmmv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-agent-switcher: init at 1.0.1 (plus shtk: init shtk at 1.7)
Date: Tue, 10 Feb 2026 17:37:52 +0000
Message-ID: <487983.rc2789345743@nixpkgs.nixlore.dev>
In-Reply-To: <487983.rc2787042251@nixpkgs.nixlore.dev>
References: <487983@nixpkgs.nixlore.dev> <487983.rc2787042251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487983#discussion_r2789345743
X-GitHub-Login: jmmv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/ssh-agent-switcher.nix b/nixos/modules/services/security/ssh-agent-switcher.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pkgs,
> +  ...
> +}:
> +let
> +  cfg = config.services.ssh-agent-switcher;
> +in
> +{
> +  meta.maintainers = [ ];

Oops, I read the guidelines on maintainers _after_ writing this and didn't even notice there was this line to update too. Fixed now.
