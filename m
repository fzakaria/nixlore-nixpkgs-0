From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.9.4
Date: Wed, 30 Jul 2025 01:13:52 +0000
Message-ID: <429463.rc2241325624@nixpkgs.nixlore.dev>
In-Reply-To: <429463.rc2241325259@nixpkgs.nixlore.dev>
References: <429463@nixpkgs.nixlore.dev> <429463.rc2241325259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429463#discussion_r2241325624
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +      annaaurora
> +      rcmlz
> +    ];
> +    platforms = lib.platforms.all;
> +    mainProgram = "filius";
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];
> +  };
> +})

My bad, didn't realize that this is not `stdenv`.
