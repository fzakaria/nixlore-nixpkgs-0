From: "szympajka" <szympajka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smithy: init at 1.68.0
Date: Tue, 17 Mar 2026 18:10:56 +0000
Message-ID: <455938.rc2948665757@nixpkgs.nixlore.dev>
In-Reply-To: <455938.rc2947740716@nixpkgs.nixlore.dev>
References: <455938@nixpkgs.nixlore.dev> <455938.rc2947740716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455938#discussion_r2948665757
X-GitHub-Login: szympajka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy/package.nix b/pkgs/by-name/sm/smithy/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ szympajka ];
> +    platforms = [
> +      "aarch64-darwin"
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "x86_64-linux"
> +    ];

addressed 👍
