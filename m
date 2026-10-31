From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Sat, 31 Oct 2026 22:28:56 +0000
Message-ID: <569488.rc4433535602@nixpkgs.nixlore.dev>
In-Reply-To: <569488.rc4392814315@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.rc4392814315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4433535602
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/contracts/definitions/file-secrets.nix b/lib/contracts/definitions/file-secrets.nix
> @@ -0,0 +1,83 @@
> [...]
> +  # }
> +  # ```
> +  interface = {
> +    _file = ./file-secrets.nix;
> +    options = {
> +      request = mkOption {
> +        description = "Request of the file secrets contract: the consumer states the file permissions it needs.";
> +        type = types.submodule {

looks like [yes](https://github.com/KiaraGrouwstra/nixpkgs/commit/8bfc447d0982#diff-47db635204a17455b10589d42e847cd9af12db60871537231518b9a9ed47de0fR59-R64)
