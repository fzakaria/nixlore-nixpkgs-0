From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Mon, 02 Nov 2026 22:50:51 +0000
Message-ID: <569488.rc4448734593@nixpkgs.nixlore.dev>
In-Reply-To: <569488.rc4391460192@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.rc4391460192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4448734593
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/contracts/definitions/file-secrets.nix b/lib/contracts/definitions/file-secrets.nix
> @@ -0,0 +1,83 @@
> [...]
> +  # ```
> +  interface = {
> +    _file = ./file-secrets.nix;
> +    options = {
> +      request = mkOption {
> +        description = "Request of the file secrets contract: the consumer states the file permissions it needs.";
> +        type = types.submodule {
> +          options = {

> is this not specific at least to nixos (/ finix?)

in retrospect, tbh if it's really just POSIX, that may seem like a de-facto common denominator for places offering nix stores these days anyway, so whatever - maybe it's more `hardcoded-secret` that did NixOS things, and that was already placed in the nixos space anyway.
