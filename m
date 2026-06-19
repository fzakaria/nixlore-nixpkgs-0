From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shapez-ce: init at 0-unstable-2026-10-16
Date: Fri, 19 Jun 2026 18:53:19 +0000
Message-ID: <436202.rc3444150697@nixpkgs.nixlore.dev>
In-Reply-To: <436202.rc3443893675@nixpkgs.nixlore.dev>
References: <436202@nixpkgs.nixlore.dev> <436202.rc3443893675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436202#discussion_r3444150697
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shapez-ce/package.nix b/pkgs/by-name/sh/shapez-ce/package.nix
> @@ -0,0 +1,204 @@
> [...]
> +  meta = {
> +    description = "Low-stakes factory building game all about the automation of shapes production";
> +    homepage = "https://shapez.io/";
> +    license = with lib.licenses; [
> +      gpl3Plus
> +
> +      # Various npm packages
> +      free

`gpl3Plus` is for the main code but there are many dependencies fetched by npm, I don't think there is anything wrong with noting it here.
