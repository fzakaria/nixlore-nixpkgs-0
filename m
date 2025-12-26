From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manager-io-server: init at 25.12.21.3153
Date: Fri, 26 Dec 2025 15:55:10 +0000
Message-ID: <474240.rc2648398397@nixpkgs.nixlore.dev>
In-Reply-To: <474240.patch.2b96639da925@nixpkgs.nixlore.dev>
References: <474240@nixpkgs.nixlore.dev> <474240.patch.2b96639da925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474240#discussion_r2648398397
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manager-io-server/package.nix b/pkgs/by-name/ma/manager-io-server/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  meta = with lib; {
> +    description = "Manager.io Server Edition (ManagerServer)";
> +    homepage = "https://www.manager.io/server-edition";
> +    license = licenses.unfree;
> +    platforms = [ "x86_64-linux" "aarch64-linux" ];
> +    mainProgram = "ManagerServer";
> +    sourceProvenance = [ sourceTypes.binaryNativeCode ];
> +  };

You can add your GitHub user as maintainer if you want. You'll also need to add yourself to the global maintainers file. You'll get notified of auto update PRs.
