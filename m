From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tdlib-purple: init at 2.1.1
Date: Mon, 29 Jun 2026 19:08:01 +0000
Message-ID: <536731.rc3494102027@nixpkgs.nixlore.dev>
In-Reply-To: <536731.rc3494048078@nixpkgs.nixlore.dev>
References: <536731@nixpkgs.nixlore.dev> <536731.rc3494048078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536731#discussion_r3494102027
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta = {
> +    homepage = "https://github.com/adrighem/tdlib-purple";
> +    description = "libpurple Telegram plugin using tdlib";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ highghlow ];
> +    platforms = lib.platforms.unix;
> +  };
> +}

Thanks
