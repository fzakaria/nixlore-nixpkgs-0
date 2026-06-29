From: "chocoblocko9" <chocoblocko9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tdlib-purple: init at 2.1.1
Date: Mon, 29 Jun 2026 18:50:01 +0000
Message-ID: <536731.rc3494000133@nixpkgs.nixlore.dev>
In-Reply-To: <536731.patch.1e81f43b1fec@nixpkgs.nixlore.dev>
References: <536731@nixpkgs.nixlore.dev> <536731.patch.1e81f43b1fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536731#discussion_r3494000133
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  tdlib,
> +  openssl,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "tdlib-purple";
> +  version = "1.1.0";
> +

```suggestion

__structuredAttrs = true;

```
surprised nixpkgs-vet didnt get this... maybe its only for stuff in `pkgs/by-name`
