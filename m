From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Thu, 12 Nov 2026 15:49:05 +0000
Message-ID: <569488.rc4552737210@nixpkgs.nixlore.dev>
In-Reply-To: <569488.rc4391913970@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.rc4391913970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4552737210
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/contracts/definitions/file-secrets.nix b/lib/contracts/definitions/file-secrets.nix
> @@ -0,0 +1,83 @@
> [...]
> +  #     default = { };
> +  #     type = types.submodule {
> +  #       options.owner = mkOption { default = cfg.user; };
> +  #     };
> +  #   };
> +  # }
> +  # ```
> +  interface = {

Do I understand this correctly? This would mean having something like for `options.contractTypes` but for the request-response plumbing, right?

I like the idea because it drives towards having a contract registry. I intend to explore this idea.
