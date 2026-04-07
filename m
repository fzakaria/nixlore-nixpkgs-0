From: "efficacy38" <efficacy38@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Tue, 07 Apr 2026 17:26:29 +0000
Message-ID: <494870.rc3046764400@nixpkgs.nixlore.dev>
In-Reply-To: <494870.rc3040559843@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.rc3040559843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3046764400
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/helpers.nix b/nixos/modules/services/backup/kopia/helpers.nix
> @@ -0,0 +1,76 @@
> [...]
> +      option,
> +      value,
> +      fileOption,
> +    }:
> +    lib.optional (value != null)
> +      "services.kopia.backups.${name}: ${option} is set as plain text and will be world-readable in the Nix store. Consider using ${fileOption} instead.";
> +
> +  hasPolicySet =

I've tried to put everything into one big Nix file, but it would become too large(more than 1000 lines) to read. Would you have any good advice?
