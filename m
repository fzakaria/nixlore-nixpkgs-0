From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wahay: init at 0.2
Date: Fri, 01 Aug 2025 16:45:02 +0000
Message-ID: <429517.rc2248419787@nixpkgs.nixlore.dev>
In-Reply-To: <429517.rc2247536771@nixpkgs.nixlore.dev>
References: <429517@nixpkgs.nixlore.dev> <429517.rc2247536771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429517#discussion_r2248419787
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wahay/package.nix b/pkgs/by-name/wa/wahay/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +buildGoModule (finalAttrs: {
> +  pname = "wahay";
> +  version = "0.2";
> +  outputs = [
> +    "out"
> +    "man"
> +  ];

Ah, interesting point about nix shell.
