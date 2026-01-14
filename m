From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Wed, 14 Jan 2026 22:25:51 +0000
Message-ID: <475728.rc2692281909@nixpkgs.nixlore.dev>
In-Reply-To: <475728.rc2690105806@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.rc2690105806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2692281909
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -0,0 +1,183 @@
> [...]
> +    homepage = "https://github.com/korcankaraokcu/PINCE";
> +    mainProgram = "pince";
> +    license = with licenses; [
> +      gpl3Plus
> +      cc-by-30
> +    ];
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ yuannan ];

I i think it also slightly slows down eval if i remember correctly due to the large extra scope.

In any case there are semi-regular tree-wide refactors every now and then to remove these.
