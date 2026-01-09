From: "puiyq" <puiyq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilibili-tui: init at 1.0.6
Date: Fri, 09 Jan 2026 13:54:55 +0000
Message-ID: <478306.rc2676279785@nixpkgs.nixlore.dev>
In-Reply-To: <478306.rc2676274588@nixpkgs.nixlore.dev>
References: <478306@nixpkgs.nixlore.dev> <478306.rc2676274588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478306#discussion_r2676279785
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili-tui/package.nix b/pkgs/by-name/bi/bilibili-tui/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  withMpv ? true,
> +  mpv-unwrapped,
> +  yt-dlp,
> +}:
> +
> +let
> +  ytDlpNoJS = yt-dlp.override {
> +    javascriptSupport = false;

https://github.com/NixOS/nixpkgs/pull/478306#discussion_r2675331616
