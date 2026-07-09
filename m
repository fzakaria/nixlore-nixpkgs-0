From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freenet-core: init at 0.1.118
Date: Thu, 09 Jul 2026 09:46:07 +0000
Message-ID: <489041.rc3550568321@nixpkgs.nixlore.dev>
In-Reply-To: <489041.patch.90b7a4915c2b@nixpkgs.nixlore.dev>
References: <489041@nixpkgs.nixlore.dev> <489041.patch.90b7a4915c2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489041#discussion_r3550568321
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freenet-core/package.nix b/pkgs/by-name/fr/freenet-core/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Freenet Core";
> +    homepage = "https://freenet.org/";
> +    license = lib.licenses.agpl3Only;
> +    platforms = with lib.platforms; linux;
> +    maintainers = [ ];

New packages must have a maintainer. You can add yourself to maintainer-list.nix
