From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twin: init at 1.0.0
Date: Mon, 21 Sep 2026 07:48:03 +0000
Message-ID: <563411.rc4060153761@nixpkgs.nixlore.dev>
In-Reply-To: <563411.rc4012950917@nixpkgs.nixlore.dev>
References: <563411@nixpkgs.nixlore.dev> <563411.rc4012950917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563411#discussion_r4060153761
X-GitHub-Login: yzhou216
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

We should open a issue with the upstream ask them to specify.  Also, if you do that, you should also ask them if they are `or-later` instead of `only`.
