From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-keystore-server: init at 0.2.0
Date: Fri, 15 May 2026 00:11:31 +0000
Message-ID: <519268.rc3245018430@nixpkgs.nixlore.dev>
In-Reply-To: <519268.patch.cbe5976194a2@nixpkgs.nixlore.dev>
References: <519268@nixpkgs.nixlore.dev> <519268.patch.cbe5976194a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519268#discussion_r3245018430
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequoia-keystore-server/package.nix b/pkgs/by-name/se/sequoia-keystore-server/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +rustPlatform.buildRustPackage (final: {
> +  pname = "sequoia-keystore-server";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitLab {
> +    owner = "sequoia-pgp";
> +    repo = "sequoia-keystore";
> +    rev = "server/v${final.version}";

if this is a tag, it should be a tag attr not rev
