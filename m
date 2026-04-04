From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Sat, 04 Apr 2026 03:19:13 +0000
Message-ID: <503451.rc3035031680@nixpkgs.nixlore.dev>
In-Reply-To: <503451.r4057989155@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev> <503451.r4057989155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r3035031680
X-GitHub-Login: yzhou216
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

Ping @bfortz @michalrus @mrVanDalo, are you OK for being added as maintainers for this?
