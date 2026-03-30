From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wlroots_0_20: init at 0.20.0
Date: Mon, 30 Mar 2026 05:30:48 +0000
Message-ID: <493519.rc3007630233@nixpkgs.nixlore.dev>
In-Reply-To: <493519.patch.053f3951c323@nixpkgs.nixlore.dev>
References: <493519@nixpkgs.nixlore.dev> <493519.patch.053f3951c323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493519#discussion_r3007630233
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
> @@ -172,4 +172,12 @@ in
> [...]
>      hash = "sha256-J+wSVUtuizaCyCn523chFbE8VtbPjyu5XYv5eLT+GM0=";
>    };
> +
> +  wlroots_0_20 = generic {
> +    version = "0.20.0";
> +    hash = "sha256-hVJlJiJK6+9RkgkmQzUzb8ypVMqsNhbQG6KfeCvxtb0=";
> +    extraBuildInputs = [
> +      lcms2

`lcms2` is already included in `buildInputs`, so there should be no need to add it to `extraBuildInputs`.
