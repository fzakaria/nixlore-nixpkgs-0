From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Sun, 10 Aug 2025 20:47:53 +0000
Message-ID: <432529.rc2265434792@nixpkgs.nixlore.dev>
In-Reply-To: <432529.patch.f2f49e34d0de@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.patch.f2f49e34d0de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2265434792
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/contracts/default.nix b/nixos/modules/contracts/default.nix
> @@ -0,0 +1,154 @@
> [...]
> +              '';
> +              type = deferredModule;
> +            };
> +            consumer = mkOption {
> +              description = ''
> +                Consumer type for a contract.
> +
> +                This option is setup automatically, define instead the `input` and `output` options.

```suggestion
                This option is set up automatically. Define instead the `input` and `output` options.
```
set up => verb
Not sure about the second part yet, but it looks like a sentence, not a clause.
