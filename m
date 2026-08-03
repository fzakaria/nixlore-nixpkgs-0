From: "gefla" <gefla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] empserver: init at 4.4.1
Date: Mon, 03 Aug 2026 20:29:35 +0000
Message-ID: <546097.rc3707447884@nixpkgs.nixlore.dev>
In-Reply-To: <546097.rc3700984488@nixpkgs.nixlore.dev>
References: <546097@nixpkgs.nixlore.dev> <546097.rc3700984488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546097#discussion_r3707447884
X-GitHub-Login: gefla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/empserver/package.nix b/pkgs/by-name/em/empserver/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    ./bootstrap
> +  '';
> +
> +  doCheck = true;
> +
> +  meta = {
> +    description = "Multi-player, client/server Internet based war game";
> +    homepage = "https://www.wolfpackempire.com/";

Decided to fix https instead. Looks like SourceForge broke https for VHOSTs at some point. Once cached DNS records have expired, it should work with the new reverse proxy terminating https in front of SF.
