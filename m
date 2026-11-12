From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Thu, 12 Nov 2026 21:49:24 +0000
Message-ID: <569488.rc4556792523@nixpkgs.nixlore.dev>
In-Reply-To: <569488.rc4551736238@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.rc4551736238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4556792523
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/contracts/definitions/file-secrets.nix b/lib/contracts/definitions/file-secrets.nix
> @@ -0,0 +1,83 @@
> [...]
> +        };
> +      };
> +
> +      response = mkOption {
> +        description = "Response of the file secrets contract: the provider states where the file is.";
> +        type = types.submodule {
> +          options = {
> +            path = mkOption {

I agree with @KiaraGrouwstra. There might be better solutions but changing upstream is out of scope here.
