From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Thu, 12 Nov 2026 14:28:06 +0000
Message-ID: <569488.rc4551736238@nixpkgs.nixlore.dev>
In-Reply-To: <569488.patch.9740488732ee@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.patch.9740488732ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4551736238
X-GitHub-Login: KiaraGrouwstra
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

in practice it might be safer to have secrets accessed not as files but over sockets - would this still support that? (question from @lassulus)
