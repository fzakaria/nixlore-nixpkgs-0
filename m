From: "sparky3387" <sparky3387@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio-service: init at 0.1.15
Date: Tue, 11 Nov 2025 08:42:38 +0000
Message-ID: <460557.rc2513326852@nixpkgs.nixlore.dev>
In-Reply-To: <460557.rc2512917887@nixpkgs.nixlore.dev>
References: <460557@nixpkgs.nixlore.dev> <460557.rc2512917887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460557#discussion_r2513326852
X-GitHub-Login: sparky3387
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stremio-service/package.nix b/pkgs/by-name/st/stremio-service/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +    description = "Modern media center that gives you the freedom to watch everything you want (Service only)";
> +    homepage = "https://www.stremio.com/";
> +    license = with lib.licenses; [
> +      gpl2Only
> +      unfree # server.js is unfree
> +    ];
> +    maintainers = with lib.maintainers; [
> +      griffi-gh

ok, sorry if i misunderstood that, but im ok taking over that role
