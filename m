From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.setproctitle: 1.3.6 -> 1.3.7
Date: Tue, 23 Sep 2025 07:28:25 +0000
Message-ID: <444696.rc2371426741@nixpkgs.nixlore.dev>
In-Reply-To: <444696.rc2366697552@nixpkgs.nixlore.dev>
References: <444696@nixpkgs.nixlore.dev> <444696.rc2366697552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444696#discussion_r2371426741
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setproctitle/default.nix b/pkgs/development/python-modules/setproctitle/default.nix
> @@ -5,31 +5,35 @@
> [...]
>  
> -  meta = with lib; {
> +  meta = rec {
>      description = "Allows a process to change its title (as displayed by system tools such as ps and top)";
>      homepage = "https://github.com/dvarrazzo/py-setproctitle";
> -    license = licenses.bsdOriginal;
> -    maintainers = with maintainers; [ exi ];
> +    changelog = "${homepage}/releases/tag/version-${version}";

Replaced
