From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] umka-lang: init at 1.5.4
Date: Sun, 02 Nov 2025 22:07:32 +0000
Message-ID: <457910.rc2485045120@nixpkgs.nixlore.dev>
In-Reply-To: <457910.rc2485037517@nixpkgs.nixlore.dev>
References: <457910@nixpkgs.nixlore.dev> <457910.rc2485037517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457910#discussion_r2485045120
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umka/package.nix b/pkgs/by-name/um/umka/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  meta = with lib; {
> +    description = "Statically typed embeddable scripting language";
> +    sourceProvenance = with sourceTypes; [ fromSource ];
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ f64u ];
> +    platforms = platforms.all;
> +    mainProgram = "umka";
> +  };

Look closely at my suggestion, global meta = with lib; pattern is discouraged, see #208242
