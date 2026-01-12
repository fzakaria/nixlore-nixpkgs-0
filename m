From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Mon, 12 Jan 2026 20:21:49 +0000
Message-ID: <475728.rc2683790123@nixpkgs.nixlore.dev>
In-Reply-To: <475728.rc2681399828@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.rc2681399828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2683790123
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +    description = "Reverse engineering tool for games (Linux alternative to Cheat Engine)";
> +    homepage = "https://github.com/korcankaraokcu/PINCE";
> +    mainProgram = "pince";
> +    license = with licenses; [
> +      gpl3Plus
> +      licenses.cc-by-30
> +    ];
> +    platforms = platforms.linux;

Good spot, I'll put in the source version then. This seems like a good reason to support building from source, despite the upstream.
