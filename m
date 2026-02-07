From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rollo-printer: init at 1.8.4
Date: Sat, 07 Feb 2026 17:12:18 +0000
Message-ID: <464258.rc2777801662@nixpkgs.nixlore.dev>
In-Reply-To: <464258.rc2777234322@nixpkgs.nixlore.dev>
References: <464258@nixpkgs.nixlore.dev> <464258.rc2777234322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464258#discussion_r2777801662
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rollo-printer/package.nix b/pkgs/by-name/ro/rollo-printer/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    meta
> +    ;
> +
> +  buildInputs = [
> +    cups
> +  ];
> +
> +  makeFlags = [

Oh sorry for confusion: My comment about adding a comment referred to `makeFlags`.  (I marked the `makeFlags` line, but the way Github displays it here is a bit ambiguous.  It is displayed clearer in the "Files changed" tab.)

I agree that the comment about `buildInputs` is not needed.
