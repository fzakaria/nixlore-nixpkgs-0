From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Tue, 27 Oct 2026 17:15:59 +0000
Message-ID: <569488.rc4391851171@nixpkgs.nixlore.dev>
In-Reply-To: <569488.patch.9740488732ee@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.patch.9740488732ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4391851171
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/contracts/definitions/file-secrets.nix b/lib/contracts/definitions/file-secrets.nix
> @@ -0,0 +1,83 @@
> [...]
> +  #       options.owner = mkOption { default = cfg.user; };
> +  #     };
> +  #   };
> +  # }
> +  # ```
> +  interface = {
> +    _file = ./file-secrets.nix;
> +    options = {

could `request` and `response` be conflated into a single type? (asked by @lassulus)
