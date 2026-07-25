From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio-service: init at 0.1.21
Date: Sat, 25 Jul 2026 19:01:19 +0000
Message-ID: <545675.rc3650829593@nixpkgs.nixlore.dev>
In-Reply-To: <545675.patch.7c51ba2a3ee2@nixpkgs.nixlore.dev>
References: <545675@nixpkgs.nixlore.dev> <545675.patch.7c51ba2a3ee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545675#discussion_r3650829593
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stremio-service/package.nix b/pkgs/by-name/st/stremio-service/package.nix
> @@ -0,0 +1,180 @@
> [...]
> +    license =
> +      with lib.licenses;
> +      AND [
> +        gpl2Only
> +        unfree # server.js is unfree
> +      ];
> +    maintainers = with lib.maintainers; [
> +      rachalaraj

could you add me to maintainers as wlel
(i wrote the original derivation and would like to maintain it :3)
