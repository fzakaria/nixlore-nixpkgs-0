From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimega: init at 3.0.1
Date: Mon, 27 Jul 2026 23:53:53 +0000
Message-ID: <544060.rc3661739022@nixpkgs.nixlore.dev>
In-Reply-To: <544060.rc3654346678@nixpkgs.nixlore.dev>
References: <544060@nixpkgs.nixlore.dev> <544060.rc3654346678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544060#discussion_r3661739022
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minimega/package.nix b/pkgs/by-name/mi/minimega/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    libpcap
> +    libpcap.lib

Removed
