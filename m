From: "ToBinio" <ToBinio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-pretty: init at 0.3.0
Date: Sat, 12 Sep 2026 17:59:58 +0000
Message-ID: <562565.rc3997077288@nixpkgs.nixlore.dev>
In-Reply-To: <562565.rc3996944327@nixpkgs.nixlore.dev>
References: <562565@nixpkgs.nixlore.dev> <562565.rc3996944327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562565#discussion_r3997077288
X-GitHub-Login: ToBinio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-pretty/package.nix b/pkgs/by-name/ca/cargo-pretty/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-6Nv/Yo2Z10YbEnqYGWwN3AxnJfv1aXPvn/JAcZ87Y4k=";
> +  };
> +
> +  cargoHash = "sha256-d9u8pyxzx+SNvQiCobTMul+KSuXMkGc//GAtBKIWd6k=";
> +
> +  meta = {
> +    description = "A cargo build wrapper with a live, animated status view";

Fixed! Thanks!
