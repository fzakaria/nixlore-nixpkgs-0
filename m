From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] php81: remove
Date: Sat, 04 Oct 2025 08:11:47 +0000
Message-ID: <448348.rc2403844757@nixpkgs.nixlore.dev>
In-Reply-To: <448348.rc2403840012@nixpkgs.nixlore.dev>
References: <448348@nixpkgs.nixlore.dev> <448348.rc2403840012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448348#discussion_r2403844757
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unit/package.nix b/pkgs/by-name/un/unit/package.nix
> @@ -8,9 +8,7 @@
>    withPython3 ? true,
>    python3,
>    ncurses,
> -  withPHP81 ? true,
> -  php81,
> -  withPHP82 ? false,
> +  withPHP82 ? true,

(just to mention it as extra information, it should even support [php85](https://github.com/nginx/unit/blob/ad736f9f4fddd844aed1eb6ee8a9dc88df5533fb/CHANGES#L12). Not something for this PR, but just wanted to mention it if someone maintaining the package sees this)
