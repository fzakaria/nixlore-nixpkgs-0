From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pro-office-calculator: move to by-name, modernize, add maintainer
Date: Sat, 18 Oct 2025 21:42:05 +0000
Message-ID: <453003.rc2442612090@nixpkgs.nixlore.dev>
In-Reply-To: <453003.rc2442579159@nixpkgs.nixlore.dev>
References: <453003@nixpkgs.nixlore.dev> <453003.rc2442579159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453003#discussion_r2442612090
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pro-office-calculator/package.nix b/pkgs/by-name/pr/pro-office-calculator/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    qt5.wrapQtAppsHook
> +  ];
> +
> +  meta = {
> +    description = "Completely normal office calculator";

And now i finding myself looking at the world record speeding entry of this, what has happened to me
