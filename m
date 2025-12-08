From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: pycharm/idea unified builds; deprecate writerside & aqua
Date: Mon, 08 Dec 2025 08:57:23 +0000
Message-ID: <466331.rc2597664988@nixpkgs.nixlore.dev>
In-Reply-To: <466331.rc2592693337@nixpkgs.nixlore.dev>
References: <466331@nixpkgs.nixlore.dev> <466331.rc2592693337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466331#discussion_r2597664988
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -390,13 +367,74 @@ rec {
> [...]
> +    _pycharm-oss
> +  );
> +
> +  pycharm-professional = lib.warnOnInstantiate "'jetbrains.pycharm-professional' has been renamed to/replaced by 'jetbrains.pycharm'" _pycharm;
> +
> +  writerside =
> +    lib.warnOnInstantiate
> +      "jetbrains.writerside: Writerside has been discontinued by Jetbrains and is not receiving updates. It will be removed in NixOS 26.05."

Changed to 26.11.
