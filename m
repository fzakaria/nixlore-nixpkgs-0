From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution{,WithPlugins}: move to pkgs/by-name
Date: Sun, 13 Sep 2026 08:58:41 +0000
Message-ID: <556534.rc3999254645@nixpkgs.nixlore.dev>
In-Reply-To: <556534.rc3942826009@nixpkgs.nixlore.dev>
References: <556534@nixpkgs.nixlore.dev> <556534.rc3942826009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556534#discussion_r3999254645
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evolution/with-plugins.nix b/pkgs/by-name/ev/evolution/with-plugins.nix
> @@ -2,8 +2,13 @@
> [...]
>    makeWrapper,
>    symlinkJoin,
> +  evolution,
>    evolution-data-server,
> -  plugins,
> +  evolution-ews,
> +  plugins ? [
> +    evolution

I don't remember the rationale of this design, and now I agree that it's weird.
