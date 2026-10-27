From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Tue, 27 Oct 2026 16:47:41 +0000
Message-ID: <569488.rc4391542096@nixpkgs.nixlore.dev>
In-Reply-To: <569488.rc4391460192@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.rc4391460192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4391542096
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

another question from lassulus: doesn't nixos already use systemd `LoadCredential` or [`tmpfiles.d`](https://search.nixos.org/options?channel=unstable&query=systemd.tmpfiles&type=options#show=option%253Asystemd.tmpfiles.rules) for secrets?
