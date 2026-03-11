From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: drop smironov
Date: Wed, 11 Mar 2026 22:31:40 +0000
Message-ID: <496610.rc2921332948@nixpkgs.nixlore.dev>
In-Reply-To: <496610.patch.2000ec68c53b@nixpkgs.nixlore.dev>
References: <496610@nixpkgs.nixlore.dev> <496610.patch.2000ec68c53b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496610#discussion_r2921332948
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yandex-disk/package.nix b/pkgs/by-name/ya/yandex-disk/package.nix
> @@ -69,8 +69,7 @@ stdenv.mkDerivation rec {
>    meta = {
>      homepage = "https://help.yandex.com/disk/cli-clients.xml";
>      description = "Free cloud file storage service";
> -    maintainers = with lib.maintainers; [
> -      smironov
> +    maintainers = [
>      ];

That's fine with `nix fmt` ? Ugh what i'm confused
