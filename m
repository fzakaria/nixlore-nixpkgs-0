From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immichframe: add version attribute
Date: Thu, 09 Jul 2026 20:58:01 +0000
Message-ID: <540097.rc3554773083@nixpkgs.nixlore.dev>
In-Reply-To: <540097.rc3554752516@nixpkgs.nixlore.dev>
References: <540097@nixpkgs.nixlore.dev> <540097.rc3554752516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540097#discussion_r3554773083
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

I'm not totally sure I understand the suggestion. If I do, wouldn't it make the api derivation depend on, and therefore need to rebuid whenever the frontend changes?
