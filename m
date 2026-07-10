From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immichframe: add version attribute
Date: Fri, 10 Jul 2026 01:11:00 +0000
Message-ID: <540097.rc3555774093@nixpkgs.nixlore.dev>
In-Reply-To: <540097.rc3554752516@nixpkgs.nixlore.dev>
References: <540097@nixpkgs.nixlore.dev> <540097.rc3554752516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540097#discussion_r3555774093
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immichframe/package.nix b/pkgs/by-name/im/immichframe/package.nix
> @@ -50,6 +50,9 @@ let
> [...]
>  writeShellApplication {
>    name = "ImmichFrame";
> +  derivationArgs = {
> +    inherit version;
> +  };
>  
>    text = ''
>      cd ${frontend}

Sorry, but you're not convincing me to make this change.
