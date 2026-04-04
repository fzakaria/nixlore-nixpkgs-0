From: "bfortz" <bfortz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Sat, 04 Apr 2026 08:30:37 +0000
Message-ID: <503451.rc3035340994@nixpkgs.nixlore.dev>
In-Reply-To: <503451.rc3035031680@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev> <503451.rc3035031680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r3035340994
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwig-studio6-unwrapped/package.nix b/pkgs/by-name/bi/bitwig-studio6-unwrapped/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +    '';
> +    homepage = "https://www.bitwig.com/";
> +    license = lib.licenses.unfree;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with lib.maintainers; [
> +      bfortz
> +      michalrus
> +      mrVanDalo

Thanks for the work so far, and sorry for not contributing yet, I'm quite overloaded at work right now, but I'll try to review this as soon as I can. Please keep me as maintainer, and of course @eleinah you should add yourself here!
