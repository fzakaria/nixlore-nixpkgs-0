From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sis: init at 1.0.1
Date: Thu, 10 Dec 2026 09:34:26 +0000
Message-ID: <600240.rc4870196418@nixpkgs.nixlore.dev>
In-Reply-To: <600240.rc4869908278@nixpkgs.nixlore.dev>
References: <600240@nixpkgs.nixlore.dev> <600240.rc4869908278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600240#discussion_r4870196418
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sis/package.nix b/pkgs/by-name/si/sis/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    maintainers = with lib.maintainers; [
> +      kmein
> +      tfc
> +    ];
> +    mainProgram = "sis";
> +    platforms = lib.platforms.linux;
> +  };
> +})

done
