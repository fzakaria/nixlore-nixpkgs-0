From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] helium: init at 0.4.6.1
Date: Sat, 20 Sep 2025 10:22:29 +0000
Message-ID: <444577.rc2365575345@nixpkgs.nixlore.dev>
In-Reply-To: <444577.rc2365568802@nixpkgs.nixlore.dev>
References: <444577@nixpkgs.nixlore.dev> <444577.rc2365568802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444577#discussion_r2365575345
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helium/package.nix b/pkgs/by-name/he/helium/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [
> +      lalit64
> +    ];
> +    platforms = [
> +      "aarch64-darwin"
> +      "x86_64-darwin"
> +    ];

(unrelated to platforms) you also must set the only executable (I assume, there's only one) as `meta.mainProgram`
