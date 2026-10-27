From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Tue, 27 Oct 2026 16:56:47 +0000
Message-ID: <569488.rc4391649681@nixpkgs.nixlore.dev>
In-Reply-To: <569488.patch.1a08a99c5d03@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.patch.1a08a99c5d03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4391649681
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/contracts/filesecrets/test.nix b/nixos/tests/contracts/filesecrets/test.nix
> @@ -0,0 +1,89 @@
> [...]
> +        };
> +
> +        mode = mkOption {
> +          type = types.str;
> +          default = "0400";
> +        };
> +
> +        content = mkOption {

should we even want to set this in the shared test, given that some other provider might choose to generate the content maybe randomly?
