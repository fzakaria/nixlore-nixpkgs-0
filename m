From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] junixsocket-common: 2.10.1 -> 2.11.1, add updateScript
Date: Thu, 03 Dec 2026 11:56:48 +0000
Message-ID: <590461.rc4784294856@nixpkgs.nixlore.dev>
In-Reply-To: <590461.rc4738101571@nixpkgs.nixlore.dev>
References: <590461@nixpkgs.nixlore.dev> <590461.rc4738101571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590461#discussion_r4784294856
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchmavenartifact/default.nix b/pkgs/build-support/fetchmavenartifact/default.nix
> @@ -96,5 +98,7 @@ stdenv.mkDerivation {
>    '';
>    # We also add a `jar` attribute that can be used to easily obtain the path
>    # to the downloaded jar file.
> -  passthru.jar = jar;
> +  passthru = passthru // {
> +    inherit jar;
> +  };

Thanks!
