From: "singhc7" <singhc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacnet-stack: 1.3.5 -> 1.5.0
Date: Sun, 31 May 2026 21:29:52 +0000
Message-ID: <516996.rc3330958884@nixpkgs.nixlore.dev>
In-Reply-To: <516996.rc3330842007@nixpkgs.nixlore.dev>
References: <516996@nixpkgs.nixlore.dev> <516996.rc3330842007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516996#discussion_r3330958884
X-GitHub-Login: singhc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bacnet-stack/package.nix b/pkgs/by-name/ba/bacnet-stack/package.nix
> @@ -2,34 +2,42 @@
> [...]
> +      -exec cp -t $out/bin {} +
>    '';
>  
>    meta = {
>      description = "BACnet open source protocol stack for embedded systems, Linux, and Windows";
> -    platforms = lib.platforms.linux;
> +    homepage = "https://bacnet.sourceforge.net/";
> +    changelog = "https://github.com/bacnet-stack/bacnet-stack/releases/tag/bacnet-stack-${finalAttrs.version}";

Updated in https://github.com/NixOS/nixpkgs/commit/6964283d71d40d64da9fb41a3f65ab25886624cf
