From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comlink 6: init at 1.0.3
Date: Fri, 27 Nov 2026 17:13:28 +0000
Message-ID: <588955.rc4722059379@nixpkgs.nixlore.dev>
In-Reply-To: <588955.rc4721388068@nixpkgs.nixlore.dev>
References: <588955@nixpkgs.nixlore.dev> <588955.rc4721388068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588955#discussion_r4722059379
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commlink_6/package.nix b/pkgs/by-name/co/commlink_6/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +
> +  meta = {
> +    description = "Installer and updater for Commlink 6";
> +    downloadPage = "https://www.rpgframework.de/commlink6-builds/linux/";
> +    homepage = "https://commlink.rocks/";
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [ guelakais ];
> +    platforms = lib.platforms.linux;

The [Docs](https://commlink.rocks/download) stay, that it works on linux. So, why shouldn't? I mean, look
