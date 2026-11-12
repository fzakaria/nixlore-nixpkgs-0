From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Thu, 12 Nov 2026 15:47:18 +0000
Message-ID: <569488.rc4552715369@nixpkgs.nixlore.dev>
In-Reply-To: <569488.rc4391851171@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.rc4391851171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4552715369
X-GitHub-Login: ibizaman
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

Less flexible and also not working for other contracts. But I agree with the initial question, I don't particularly like that we have to have request and response as sub-object just to avoid infinite recursions.
