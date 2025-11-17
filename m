From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptcpdump: init at 0.37.0
Date: Mon, 17 Nov 2025 14:33:39 +0000
Message-ID: <437003.rc2534316569@nixpkgs.nixlore.dev>
In-Reply-To: <437003.patch.bea5958c63ff@nixpkgs.nixlore.dev>
References: <437003@nixpkgs.nixlore.dev> <437003.patch.bea5958c63ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437003#discussion_r2534316569
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pt/ptcpdump/package.nix b/pkgs/by-name/pt/ptcpdump/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  fetchFromGitHub,
> +  buildGoModule,
> +  libpcap,
> +}:
> +
> +buildGoModule (finalAttr: {
> +  pname = "ptcpdump";
> +  version = "0.35.0";

0.37.0 is out. If you don't mind I can update your commit
