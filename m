From: "ricardomaps" <ricardomaps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twin: init at 1.0.0
Date: Tue, 15 Sep 2026 18:25:34 +0000
Message-ID: <563411.rc4018879601@nixpkgs.nixlore.dev>
In-Reply-To: <563411.rc4012950917@nixpkgs.nixlore.dev>
References: <563411@nixpkgs.nixlore.dev> <563411.rc4012950917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563411#discussion_r4018879601
X-GitHub-Login: ricardomaps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tw/twin/package.nix b/pkgs/by-name/tw/twin/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  meta = {
> +    description = "Text mode window environment";
> +    homepage = "https://github.com/cosmos72/twin";
> +    changelog = "https://github.com/cosmos72/twin/blob/${finalAttrs.src.rev}/Changelog.txt";
> +    license = with lib.licenses; [
> +      gpl2Only
> +      lgpl2Only

I am honestly not sure, the COPYING has a GPL license and the COPYING.LIB has a very old (still named Library GPL) LGPL license. Looking at the files individually, some declare LGPL and others GPL. Should it be an AND?  I think I will also split the outputs
