From: "janhencic" <janhencic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remark42: init at 1.15.0
Date: Thu, 05 Feb 2026 13:47:20 +0000
Message-ID: <483661.rc2769271475@nixpkgs.nixlore.dev>
In-Reply-To: <483661.rc2766391867@nixpkgs.nixlore.dev>
References: <483661@nixpkgs.nixlore.dev> <483661.rc2766391867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483661#discussion_r2769271475
X-GitHub-Login: janhencic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/remark42/package.nix b/pkgs/by-name/re/remark42/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Self-hosted comment engine that embeds a statically built frontend";
> +    homepage = "https://remark42.com/";
> +    license = licenses.mit;
> +    mainProgram = "remark42";
> +    platforms = platforms.unix;
> +

Removed in https://github.com/NixOS/nixpkgs/pull/483661/changes/c86318e0332429ba29d38fc3d282ce29611cef2e.
