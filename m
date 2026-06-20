From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wooting-bg-service: init at 0.4.8
Date: Sat, 20 Jun 2026 12:07:50 +0000
Message-ID: <529138.rc3446240094@nixpkgs.nixlore.dev>
In-Reply-To: <529138.rc3412100114@nixpkgs.nixlore.dev>
References: <529138@nixpkgs.nixlore.dev> <529138.rc3412100114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529138#discussion_r3446240094
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wooting-bg-service/package.nix b/pkgs/by-name/wo/wooting-bg-service/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    homepage = "https://wooting.io/wootility";
> +    description = "Customization and management software for Wooting keyboards";
> +    platforms = builtins.attrNames availablePlatforms;
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [
> +      sodiboo
> +      returntoreality
> +    ];

I'm undecided
